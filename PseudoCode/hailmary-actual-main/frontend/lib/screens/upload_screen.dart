import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../services/api_service.dart';
import '../models/analysis_result.dart';
import '../models/symptom_profile.dart';
import 'results_screen.dart';
import 'symptom_analysis_screen.dart';

// ── Medicine entry helper ──────────────────────────────────────
class _MedEntry {
  final name   = TextEditingController();
  final dosage = TextEditingController();
  String timing = 'Morning';
  void dispose() { name.dispose(); dosage.dispose(); }
}

// ── Screen ────────────────────────────────────────────────────
class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});
  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen>
    with SingleTickerProviderStateMixin {

  File?        _xray;
  File?        _prescription;
  final List<File>      _reports  = [];
  final List<_MedEntry> _meds     = [];
  SymptomProfile?       _symptoms;

  final _name   = TextEditingController();
  final _age    = TextEditingController();
  final _pid    = TextEditingController();
  String _gender     = 'Male';
  bool   _submitting = false;
  String? _xrayErr;

  late final AnimationController _pulse;
  late final Animation<double>   _pulseAnim;

  bool get _isDay {
    final m = DateTime.now().hour * 60 + DateTime.now().minute;
    return m >= 299 && m < 1020;
  }
  Color get _accent => _isDay ? AppColors.warning : AppColors.primary;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat(reverse: true);
    _pulseAnim = Tween(begin: 0.92, end: 1.08)
        .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _name.dispose(); _age.dispose(); _pid.dispose(); _pulse.dispose();
    for (final m in _meds) m.dispose();
    super.dispose();
  }

  Future<void> _pickXray(ImageSource src) async {
    final p = await ImagePicker().pickImage(source: src, maxWidth: 1024, imageQuality: 90);
    if (p == null) return;
    final f = File(p.path);
    final len = await f.length();
    final ext = p.path.split('.').last.toLowerCase();
    setState(() {
      _xray = f;
      _xrayErr = len < 20000 ? 'File too small (>20 KB required).'
                 : !['jpg','jpeg','png'].contains(ext) ? 'Use JPG or PNG.'
                 : null;
    });
  }

  Future<void> _pickPdf() async {
    final r = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
    final path = r?.files.single.path;
    if (path != null) setState(() => _prescription = File(path));
  }

  Future<void> _pickReports() async {
    final r = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf'], allowMultiple: true);
    if (r == null) return;
    setState(() {
      _reports..clear()..addAll(r.files.where((f) => f.path != null).map((f) => File(f.path!)));
    });
  }

  Future<void> _submit() async {
    if (_xray == null)         { _snack('Select an X-ray image first', err: true); return; }
    if (_xrayErr != null)      { _snack(_xrayErr!, err: true); return; }
    if (_name.text.isEmpty)    { _snack('Enter patient name', err: true); return; }
    if (_age.text.isEmpty)     { _snack('Enter patient age', err: true); return; }
    for (final m in _meds) {
      if (m.name.text.trim().isEmpty) { _snack('Fill all medicine names or remove empty entries', err: true); return; }
    }

    setState(() => _submitting = true);
    try {
      await ApiService().createPatient(
        name: _name.text, age: int.tryParse(_age.text), gender: _gender,
      );
      const patientId = ApiService.defaultPatientId;
      await ApiService().uploadPatientData(
        patientId: patientId, xrayFile: _xray,
        prescriptionPdf: _prescription, reports: _reports,
        symptoms: _symptoms?.toMap() ?? {},
      );
      final refreshedDash = await ApiService().getDashboard(patientId: patientId);
      for (final m in _meds) {
        if (m.name.text.trim().isNotEmpty) {
          await ApiService().addMedicine(
            patientId: patientId,
            name: m.name.text.trim(),
            dosage: m.dosage.text.trim().isEmpty ? null : m.dosage.text.trim(),
            timing: m.timing,
          );
        }
      }
      final xray    = refreshedDash['latest_xray'] as Map<String, dynamic>?;
      final tbScore = (refreshedDash['tb_score'] as num?)?.toDouble();
      final whitePatchScore = (xray?['findings']?['white_patch_analysis']?['opacity_percentage'] as num?)?.toDouble() ?? 0.0;
      final patchesList = xray?['findings']?['white_patch_analysis']?['patches'] as List<dynamic>?;
      final affectedZones = patchesList?.map((p) => p['location'].toString()).toList() ?? <String>[];

      final result  = AnalysisResult.fromJson({
        'prediction'       : xray?['prediction'] == 'TB Positive' ? 'TB_DETECTED' : 'NORMAL',
        'confidence'       : xray?['confidence'] ?? 0.0,
        'risk_level'       : tbScore == null ? 'LOW' : tbScore >= 70 ? 'HIGH' : tbScore >= 40 ? 'MEDIUM' : 'LOW',
        'heatmap_url'      : refreshedDash['heatmap_url'] ?? '',
        'recommendation'   : '',
        'white_patch_score': whitePatchScore,
        'affected_zones'   : affectedZones,
        'symptom_risk'     : refreshedDash['symptoms'] == null ? 'LOW' : 'STORED',
      });
      if (!mounted) return;
      Navigator.push(context, MaterialPageRoute(builder: (_) => ResultsScreen(
        result: result, xrayFile: _xray,
        symptoms: _symptoms ?? const SymptomProfile(),
        patientName: _name.text.isEmpty ? 'Unknown' : _name.text,
        patientAge: _age.text.isEmpty ? '—' : _age.text,
        patientGender: _gender,
        patientId: _pid.text.isEmpty ? 'N/A' : _pid.text,
      )));
    } catch (e) {
      debugPrint('Upload error: $e');
      if (mounted) setState(() => _submitting = false);
      _snack('Upload failed: $e', err: true);
    }
  }

  void _snack(String msg, {bool err = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.inter(color: Colors.white)),
      backgroundColor: err ? AppColors.emergency : AppColors.safe,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  // ── Build ──────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(children: [
        Positioned(top: -80, right: -80, child: Container(
          width: 280, height: 280,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [_accent.withOpacity(0.07), Colors.transparent]),
          ),
        )),
        SafeArea(child: Column(children: [
          _header(),
          Expanded(child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 14),
              _xraySection(),
              const SizedBox(height: 20),
              _pdfSection(),
              const SizedBox(height: 20),
              _patientSection(),
              const SizedBox(height: 20),
              _symptomCard(),
              const SizedBox(height: 20),
              _medicineSection(),
              const SizedBox(height: 28),
              _submitBtn(),
              const SizedBox(height: 48),
            ]),
          )),
        ])),
      ]),
    );
  }

  // ── Header ────────────────────────────────────────────────────
  Widget _header() => Container(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.divider))),
    child: Row(children: [
      GestureDetector(
        onTap: () => Navigator.maybePop(context),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.divider),
          ),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: AppColors.textPrimary),
        ),
      ),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Upload Medical Data', style: GoogleFonts.outfit(
            fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        Text('AI-Powered TB Diagnostic', style: GoogleFonts.inter(
            fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w500)),
      ]),
      const Spacer(),
      AnimatedBuilder(animation: _pulseAnim, builder: (_, __) => Transform.scale(
        scale: _pulseAnim.value,
        child: Container(width: 9, height: 9, decoration: BoxDecoration(
          color: AppColors.safe, shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: AppColors.safe.withOpacity(0.5), blurRadius: 8, spreadRadius: 2)],
        )),
      )),
    ]),
  );

  // ── X-Ray section ─────────────────────────────────────────────
  Widget _xraySection() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _lbl('CHEST X-RAY', Icons.image_search_rounded),
    const SizedBox(height: 10),
    AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
      ),
      child: _xray != null ? _xrayPreview() : _xrayPlaceholder(),
    ),
    if (_xrayErr != null) ...[
      const SizedBox(height: 6),
      Row(children: [
        Icon(Icons.error_outline, size: 13, color: AppColors.emergency),
        const SizedBox(width: 5),
        Text(_xrayErr!, style: GoogleFonts.inter(fontSize: 11, color: AppColors.emergency)),
      ]),
    ],
  ]);

  Widget _xrayPlaceholder() => Container(
    color: AppColors.surfaceAlt.withOpacity(0.8),
    padding: const EdgeInsets.all(28),
    child: Column(children: [
      AnimatedBuilder(animation: _pulseAnim, builder: (_, __) => Transform.scale(
        scale: 0.97 + (_pulseAnim.value - 0.92) * 0.5,
        child: Container(
          width: 72, height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              AppColors.primary.withOpacity(0.18), AppColors.primary.withOpacity(0.04)]),
            border: Border.all(color: AppColors.primary.withOpacity(0.35), width: 1.5),
          ),
          child: Icon(Icons.cloud_upload_outlined, color: AppColors.primary, size: 32),
        ),
      )),
      const SizedBox(height: 14),
      Text('Tap to Upload Chest X-Ray', style: GoogleFonts.outfit(
          fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      const SizedBox(height: 3),
      Text('PA / AP view  ·  JPG or PNG  ·  Min 20 KB',
          style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
      const SizedBox(height: 18),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        _upBtn(Icons.camera_alt_outlined, 'Camera', AppColors.primary, () => _pickXray(ImageSource.camera)),
        const SizedBox(width: 12),
        _upBtn(Icons.photo_library_outlined, 'Gallery', AppColors.safe, () => _pickXray(ImageSource.gallery)),
      ]),
    ]),
  );

  Widget _xrayPreview() => Column(children: [
    Stack(children: [
      ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(17)),
        child: Image.file(_xray!, height: 200, width: double.infinity, fit: BoxFit.cover),
      ),
      Positioned(top: 10, left: 10, child: _badge(
        _xrayErr != null ? 'Issue' : 'Ready',
        _xrayErr != null ? Icons.warning_amber_rounded : Icons.check_circle_rounded,
        _xrayErr != null ? AppColors.emergency : AppColors.safe,
      )),
      Positioned(top: 10, right: 10, child: GestureDetector(
        onTap: () => setState(() { _xray = null; _xrayErr = null; }),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
          child: const Icon(Icons.close, color: Colors.white, size: 14),
        ),
      )),
    ]),
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      color: AppColors.surfaceAlt,
      child: Row(children: [
        Icon(Icons.info_outline, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text('Image loaded — AI ready', style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
        const Spacer(),
        GestureDetector(
          onTap: () => _pickXray(ImageSource.gallery),
          child: Text('Change', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary)),
        ),
      ]),
    ),
  ]);

  // ── PDF section ───────────────────────────────────────────────
  Widget _pdfSection() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _lbl('PRESCRIPTION & REPORTS', Icons.picture_as_pdf_outlined),
    const SizedBox(height: 10),
    GlassCard(padding: const EdgeInsets.all(16), child: Column(children: [
      _pdfRow('Prescription PDF',
          _prescription?.path.split(Platform.pathSeparator).last ?? '--',
          _pickPdf),
      const Divider(height: 20),
      _pdfRow('Medical Reports',
          _reports.isEmpty ? '--' : '${_reports.length} file(s)',
          _pickReports),
    ])),
  ]);

  Widget _pdfRow(String title, String value, VoidCallback onTap) => Row(children: [
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      const SizedBox(height: 2),
      Text(value, maxLines: 1, overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
    ])),
    TextButton.icon(onPressed: onTap,
        icon: const Icon(Icons.upload_file_rounded, size: 16),
        label: const Text('Select')),
  ]);

  // ── Patient section ───────────────────────────────────────────
  Widget _patientSection() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _lbl('PATIENT INFORMATION', Icons.person_outline_rounded),
    const SizedBox(height: 10),
    GlassCard(padding: const EdgeInsets.all(18), child: Column(children: [
      _field(_name, 'Full Name', Icons.badge_outlined),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _field(_age, 'Age', Icons.cake_outlined, numeric: true)),
        const SizedBox(width: 12),
        Expanded(child: _field(_pid, 'Patient ID', Icons.fingerprint_rounded)),
      ]),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        value: _gender,
        dropdownColor: AppColors.surfaceAlt,
        style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
        decoration: InputDecoration(
          labelText: 'Biological Sex',
          labelStyle: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
          prefixIcon: Icon(Icons.wc_outlined, size: 18, color: AppColors.textSecondary),
        ),
        items: ['Male', 'Female', 'Other'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
        onChanged: (v) => setState(() => _gender = v ?? 'Male'),
      ),
    ])),
  ]);

  // ── Symptom card ──────────────────────────────────────────────
  Widget _symptomCard() {
    final done = _symptoms != null;
    return GestureDetector(
      onTap: () async {
        final r = await Navigator.push<SymptomProfile>(
          context, MaterialPageRoute(builder: (_) => SymptomAnalysisScreen(initial: _symptoms)));
        if (r != null) setState(() => _symptoms = r);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [_accent.withOpacity(0.10), AppColors.surfaceAlt]),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _accent.withOpacity(done ? 0.5 : 0.25)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: _accent.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(done ? Icons.assignment_turned_in_rounded : Icons.assignment_outlined,
                color: _accent, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Symptom Analysis', style: GoogleFonts.outfit(
                fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 3),
            Text(done
                ? 'Risk: ${_symptoms!.riskCategory}  ·  Score: ${_symptoms!.score}'
                : 'Tap to fill clinical symptom questionnaire',
                style: GoogleFonts.inter(fontSize: 12,
                    color: done ? _accent : AppColors.textSecondary,
                    fontWeight: done ? FontWeight.w600 : FontWeight.w400)),
          ])),
          Icon(done ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
              color: done ? AppColors.safe : AppColors.textSecondary),
        ]),
      ),
    );
  }

  // ── Medicine section ──────────────────────────────────────────
  Widget _medicineSection() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _lbl('MEDICINES (MANUAL ENTRY — OPTIONAL)', Icons.medication_outlined),
    const SizedBox(height: 10),
    ...List.generate(_meds.length, (i) {
      final m = _meds[i];
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GlassCard(padding: const EdgeInsets.all(14), child: Column(children: [
          Row(children: [
            Expanded(child: _field(m.name, 'Medicine Name', Icons.local_pharmacy_outlined)),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => setState(() { m.dispose(); _meds.removeAt(i); }),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.emergency.withOpacity(0.12), shape: BoxShape.circle),
                child: Icon(Icons.close_rounded, size: 16, color: AppColors.emergency),
              ),
            ),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _field(m.dosage, 'Dosage (e.g. 500mg)', Icons.scale_outlined)),
            const SizedBox(width: 10),
            Expanded(child: DropdownButtonFormField<String>(
              value: m.timing,
              dropdownColor: AppColors.surfaceAlt,
              style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(
                labelText: 'Timing',
                labelStyle: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12),
                prefixIcon: Icon(Icons.schedule_outlined, size: 16, color: AppColors.textSecondary),
              ),
              items: ['Morning', 'Afternoon', 'Night', 'Morning & Night', 'Thrice Daily']
                  .map((t) => DropdownMenuItem(value: t, child: Text(t, style: GoogleFonts.inter(fontSize: 12))))
                  .toList(),
              onChanged: (v) => setState(() => m.timing = v ?? 'Morning'),
            )),
          ]),
        ])),
      );
    }),
    GestureDetector(
      onTap: () => setState(() => _meds.add(_MedEntry())),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primary.withOpacity(0.4)),
          color: AppColors.primary.withOpacity(0.04),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.add_circle_outline_rounded, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Text('Add Medicine', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
        ]),
      ),
    ),
  ]);

  // ── Submit button ─────────────────────────────────────────────
  Widget _submitBtn() => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: _submitting ? null : _submit,
      style: ElevatedButton.styleFrom(
        backgroundColor: _submitting ? AppColors.divider : AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 0,
      ),
      child: _submitting
          ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.primary)),
              const SizedBox(width: 14),
              Text('Uploading & Analyzing…',
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            ])
          : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.upload_rounded, size: 20),
              const SizedBox(width: 10),
              Text('Upload & Analyze', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
            ]),
    ),
  );

  // ── Micro-helpers ─────────────────────────────────────────────
  Widget _lbl(String text, IconData icon) => Row(children: [
    Icon(icon, size: 13, color: AppColors.primary),
    const SizedBox(width: 6),
    Text(text, style: GoogleFonts.inter(
        fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.4, color: AppColors.textTertiary)),
  ]);

  Widget _field(TextEditingController ctrl, String label, IconData icon, {bool numeric = false}) =>
    TextField(
      controller: ctrl,
      keyboardType: numeric ? TextInputType.number : TextInputType.text,
      style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
        prefixIcon: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );

  Widget _upBtn(IconData icon, String label, Color color, VoidCallback onTap) =>
    GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Row(children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
        ]),
      ),
    );

  Widget _badge(String label, IconData icon, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(color: color.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 11, color: Colors.white),
      const SizedBox(width: 4),
      Text(label, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
    ]),
  );
}
