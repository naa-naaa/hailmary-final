import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class CoughScreen extends StatefulWidget {
  const CoughScreen({super.key});

  @override
  State<CoughScreen> createState() => _CoughScreenState();
}

class _CoughScreenState extends State<CoughScreen>
    with TickerProviderStateMixin {
  bool _isRecording = false;
  bool _isAnalyzing = false;
  String? _recordingPath;
  Map<String, dynamic>? _analysisResult;
  String? _errorMessage;

  late AnimationController _pulseController;
  late AnimationController _waveController;
  late AnimationController _fadeController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _fadeAnimation;

  final AudioRecorder _audioRecorder = AudioRecorder();

  // Values populated from API result (fallback to defaults)
  double _recoveryIndex = 0.0;
  int _coughsToday = 0;
  double _severityScore = 0.0;
  String _severityLabel = '—';
  List<double> _weeklyTrend = [0, 0, 0, 0, 0, 0];

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _waveController.dispose();
    _fadeController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      await _stopRecording();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    try {
      final hasPermission = await _audioRecorder.hasPermission();
      if (!hasPermission) {
        _showError('Microphone permission denied.');
        return;
      }

      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}/cough_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _audioRecorder.start(
        const RecordConfig(encoder: AudioEncoder.wav),
        path: path,
      );

      setState(() {
        _isRecording = true;
        _errorMessage = null;
        _recordingPath = path;
      });
      _pulseController.repeat();
      _waveController.repeat();
    } catch (e) {
      _showError('Failed to start recording: $e');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      _pulseController.stop();
      _pulseController.reset();
      _waveController.stop();
      _waveController.reset();

      setState(() {
        _isRecording = false;
        _recordingPath = path;
      });

      if (path != null && File(path).existsSync()) {
        await _analyzeRecording(path);
      }
    } catch (e) {
      _showError('Failed to stop recording: $e');
      setState(() => _isRecording = false);
    }
  }

  Future<void> _analyzeRecording(String path) async {
    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
    });

    try {
      final result =
          await ApiService().analyzeCough(audioFile: File(path));

      setState(() {
        _analysisResult = result;
        _isAnalyzing = false;

        _recoveryIndex =
            (result['recovery_index'] as num?)?.toDouble() ?? 0.0;
        _coughsToday =
            (result['cough_count_estimate'] as num?)?.toInt() ?? 0;
        _severityScore =
            (result['voice_score'] as num?)?.toDouble() ?? 0.0;
        _severityLabel = (result['severity'] as String?) ?? '—';

        // Build a pseudo-trend from the current score (in a real app this
        // would come from historical API data)
        final base = _severityScore;
        _weeklyTrend = List.generate(6, (i) {
          final jitter = (5 - i) * 3.0 + (i * 0.7);
          return (base + jitter).clamp(0, 100);
        });
      });
    } catch (e) {
      setState(() {
        _isAnalyzing = false;
      });
      _showError('Analysis failed: $e');
    }
  }

  void _showError(String msg) {
    setState(() => _errorMessage = msg);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.emergency,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Cough Analysis',
            style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // ── Mic Button + Pulse Rings ──
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Pulse rings
                          if (_isRecording) ...[
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (_, __) => Container(
                                width: 160 * _pulseAnimation.value,
                                height: 160 * _pulseAnimation.value,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.emergency.withValues(
                                        alpha:
                                            (1 - _pulseController.value) * 0.4),
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (_, __) {
                                final delayed =
                                    (_pulseController.value + 0.5) % 1.0;
                                final scale = 1.0 + (delayed * 0.4);
                                return Container(
                                  width: 160 * scale,
                                  height: 160 * scale,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.emergency.withValues(
                                          alpha: (1 - delayed) * 0.25),
                                      width: 1.5,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                          // Mic button
                          GestureDetector(
                            onTap: _isAnalyzing ? null : _toggleRecording,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: _isRecording
                                      ? [
                                          AppColors.emergency
                                              .withValues(alpha: 0.9),
                                          AppColors.emergency,
                                        ]
                                      : [
                                          AppColors.info
                                              .withValues(alpha: 0.85),
                                          AppColors.info,
                                        ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: (_isRecording
                                            ? AppColors.emergency
                                            : AppColors.info)
                                        .withValues(alpha: 0.3),
                                    blurRadius: 30,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: _isAnalyzing
                                  ? const Padding(
                                      padding: EdgeInsets.all(36),
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 3,
                                      ),
                                    )
                                  : Icon(
                                      _isRecording
                                          ? Icons.stop_rounded
                                          : Icons.mic_rounded,
                                      size: 48,
                                      color: Colors.white,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _isAnalyzing
                          ? 'Analysing cough audio...'
                          : _isRecording
                              ? 'Recording... Tap to stop'
                              : 'Tap to start recording',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: _isRecording
                            ? AppColors.emergency
                            : AppColors.textSecondary,
                        fontWeight:
                            _isRecording ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ── Animated Waveform ──
              SizedBox(
                height: 70,
                child: AnimatedBuilder(
                  animation: _waveController,
                  builder: (context, _) {
                    return CustomPaint(
                      size: Size(MediaQuery.of(context).size.width - 48, 70),
                      painter: _WaveformPainter(
                        isActive: _isRecording,
                        phase: _waveController.value * 2 * pi,
                        color: _isRecording
                            ? AppColors.emergency
                            : AppColors.info.withValues(alpha: 0.3),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 28),

              // ── Show results only after analysis ──
              if (_analysisResult != null) ...[
                // ── Recovery Index ──
                Text(
                  'Recovery Index',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                GlassCard(
                  accentColor: AppColors.safe,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _recoveryIndex.toStringAsFixed(2),
                                style: GoogleFonts.outfit(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                'out of 1.00',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: (_recoveryIndex >= 0.6
                                      ? AppColors.safe
                                      : AppColors.warning)
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                    _recoveryIndex >= 0.6
                                        ? Icons.trending_up_rounded
                                        : Icons.trending_down_rounded,
                                    color: _recoveryIndex >= 0.6
                                        ? AppColors.safe
                                        : AppColors.warning,
                                    size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  _recoveryIndex >= 0.6
                                      ? 'Improving'
                                      : 'Needs Attention',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: _recoveryIndex >= 0.6
                                        ? AppColors.safe
                                        : AppColors.warning,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Progress bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          height: 12,
                          child: Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.safe.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              FractionallySizedBox(
                                widthFactor: _recoveryIndex,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.safe
                                            .withValues(alpha: 0.7),
                                        AppColors.safe,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ── Cough Frequency Metrics ──
                Text(
                  'Cough Metrics',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.graphic_eq_rounded,
                        label: 'Detected',
                        value: '$_coughsToday',
                        unit: 'coughs',
                        color: AppColors.info,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.speed_rounded,
                        label: 'Voice Score',
                        value: _severityScore.toStringAsFixed(1),
                        unit: '/ 100',
                        color: AppColors.emergency,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.healing_rounded,
                        label: 'Severity',
                        value: _severityLabel,
                        unit: '',
                        color: AppColors.warning,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.favorite_rounded,
                        label: 'Recovery',
                        value: (_recoveryIndex * 100).toStringAsFixed(0),
                        unit: '%',
                        color: AppColors.safe,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Spectral Features (from API) ──
                if (_analysisResult!.containsKey('spectral_features')) ...[
                  Text(
                    'Spectral Analysis',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GlassCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _spectralRow(
                          'Zero-Crossing Rate',
                          ((_analysisResult!['spectral_features']['zero_crossing_rate'] ?? 0) as num).toStringAsFixed(4),
                        ),
                        _spectralRow(
                          'RMS Energy',
                          ((_analysisResult!['spectral_features']['rms_energy'] ?? 0) as num).toStringAsFixed(4),
                        ),
                        _spectralRow(
                          'Spectral Centroid',
                          '${((_analysisResult!['spectral_features']['spectral_centroid_hz'] ?? 0) as num).toStringAsFixed(1)} Hz',
                        ),
                        _spectralRow(
                          'Spectral Rolloff',
                          '${((_analysisResult!['spectral_features']['spectral_rolloff_hz'] ?? 0) as num).toStringAsFixed(1)} Hz',
                        ),
                        _spectralRow(
                          'Duration',
                          '${((_analysisResult!['spectral_features']['duration_seconds'] ?? 0) as num).toStringAsFixed(1)} sec',
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // ── Trend Chart ──
                Text(
                  'Severity Trend',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 160,
                        child: _TrendBars(data: _weeklyTrend),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(6, (i) {
                          return Text(
                            'W${i + 1}',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppColors.textTertiary,
                              fontWeight: FontWeight.w500,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                // Empty state before first analysis
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.mic_none_rounded,
                          size: 64,
                          color: AppColors.textTertiary.withValues(alpha: 0.3)),
                      const SizedBox(height: 16),
                      Text(
                        'Record a cough sample to analyse',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'The AI will extract spectral features\nand assess cough severity',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color:
                              AppColors.textTertiary.withValues(alpha: 0.6),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _spectralRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.inter(
                  fontSize: 13, color: AppColors.textSecondary)),
          Text(value,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              )),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════
//  Waveform Painter
// ══════════════════════════════════════════════════════════════════════

class _WaveformPainter extends CustomPainter {
  final bool isActive;
  final double phase;
  final Color color;

  _WaveformPainter({
    required this.isActive,
    required this.phase,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    final midY = size.height / 2;
    final barCount = 50;
    final barWidth = size.width / barCount;
    final rand = Random(42);

    if (isActive) {
      for (int i = 0; i < barCount; i++) {
        final x = i * barWidth + barWidth / 2;
        final amplitude = (sin(phase + i * 0.3) * 0.5 + 0.5) *
            (rand.nextDouble() * 0.6 + 0.4);
        final h = amplitude * size.height * 0.8;
        canvas.drawLine(
          Offset(x, midY - h / 2),
          Offset(x, midY + h / 2),
          paint,
        );
      }
    } else {
      path.moveTo(0, midY);
      for (int i = 0; i <= barCount; i++) {
        final x = i * barWidth;
        final y = midY + sin(i * 0.5) * 3;
        path.lineTo(x, y);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) => true;
}

// ══════════════════════════════════════════════════════════════════════
//  Metric Card
// ══════════════════════════════════════════════════════════════════════

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String unit;
  final Color color;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      accentColor: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const Spacer(),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(children: [
              TextSpan(
                text: value,
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              TextSpan(
                text: ' $unit',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.textTertiary,
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════
//  Trend Bars
// ══════════════════════════════════════════════════════════════════════

class _TrendBars extends StatelessWidget {
  final List<double> data;

  const _TrendBars({required this.data});

  @override
  Widget build(BuildContext context) {
    final maxVal = data.reduce(max);
    if (maxVal == 0) {
      return const Center(child: Text('No trend data'));
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(data.length, (i) {
        final ratio = data[i] / maxVal;
        final isLast = i == data.length - 1;
        final t = i / (data.length - 1);
        final color = Color.lerp(AppColors.info, AppColors.safe, t)!;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${data[i].toInt()}',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isLast ? AppColors.safe : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedContainer(
                  duration: Duration(milliseconds: 400 + i * 100),
                  curve: Curves.easeOut,
                  height: ratio * 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        color,
                        color.withValues(alpha: 0.6),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
