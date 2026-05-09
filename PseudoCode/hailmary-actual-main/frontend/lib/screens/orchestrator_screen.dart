import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';

class OrchestratorScreen extends StatefulWidget {
  const OrchestratorScreen({super.key});

  @override
  State<OrchestratorScreen> createState() => _OrchestratorScreenState();
}

class _OrchestratorScreenState extends State<OrchestratorScreen> {
  bool _isLoading = false;
  Map<String, dynamic>? _result;

  void _runOrchestrator() async {
    setState(() {
      _isLoading = true;
      _result = null;
    });

    try {
      final result = await ApiService().refreshPatient(patientId: 1);

      if (!mounted) return;
      setState(() {
        _result = result;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error running diagnosis: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Unified Diagnosis',
          style: GoogleFonts.outfit(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              Text(
                'Comprehensive Tuberculosis Assessment',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Our AI orchestrator analyzes your X-rays, symptoms, vitals, cough audio, and medical reports to generate a unified Tuberculosis Propensity Score (TPS).',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _runOrchestrator,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: _isLoading 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.analytics_rounded, color: Colors.white),
                label: Text(
                  _isLoading ? 'Analyzing Data...' : 'Run Full Diagnosis',
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
              const SizedBox(height: 32),
              if (_result != null) _buildResultCard(),
            ],
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    final double? tps = (_result?['tps'] as num?)?.toDouble();
    final String status = _result?['tps_status'] ?? 'No Data';
    final Map<String, dynamic> breakdown = _result?['breakdown'] ?? {};

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'TPS Score',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tps == null ? '--' : '${tps.toStringAsFixed(1)} / 100',
            style: GoogleFonts.outfit(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: (tps ?? 0) > 70 ? AppColors.emergency : (tps ?? 0) > 40 ? AppColors.warning : AppColors.safe,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: ((tps ?? 0) > 70 ? AppColors.emergency : (tps ?? 0) > 40 ? AppColors.warning : AppColors.safe).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status.toUpperCase(),
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: (tps ?? 0) > 70 ? AppColors.emergency : (tps ?? 0) > 40 ? AppColors.warning : AppColors.safe,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          _buildBreakdownRow('TB Detection (X-Ray)', breakdown['xray']?['value']),
          _buildBreakdownRow('Symptoms Score', breakdown['symptoms']?['value']),
          _buildBreakdownRow('Report Analysis', breakdown['reports']?['value']),
          _buildBreakdownRow('Adherence Risk', breakdown['adherence']?['value']),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String title, dynamic score) {
    final double? parsedScore = (score is num) ? score.toDouble() : null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            parsedScore == null ? '--' : '${parsedScore.toStringAsFixed(1)} / 100',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
