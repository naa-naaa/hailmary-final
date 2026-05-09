import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/emergency_event.dart';
import '../models/analysis_result.dart';
import '../models/vitals_result.dart';
import '../models/health_record.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late final Dio _dio;
  static const int defaultPatientId = 1;
  static final ValueNotifier<int> dashboardRefreshTick = ValueNotifier<int>(0);

  // Use the local network IP instead of loopback to allow mobile devices to connect
  static String get _baseUrl {
    if (kIsWeb) return 'http://localhost:8000';
    if (Platform.isAndroid || Platform.isIOS) {
      return 'http://10.134.109.1:8000'; // Machine's Wi-Fi IP address
    }
    return 'http://127.0.0.1:8000';
  }

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
      },
    ));

    // Logging interceptor for debug
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => debugPrint('[API] $obj'),
    ));
  }

  // ─── Emergency ──────────────────────────────────────────────

  Future<EmergencyEvent> triggerEmergency({
    required String userId,
    required String location,
    required String description,
  }) async {
    final response = await _dio.post('/emergency', data: {
      'user_id': userId,
      'location': location,
      'description': description,
      'timestamp': DateTime.now().toIso8601String(),
    });
    return EmergencyEvent.fromJson(response.data);
  }

  // ─── ML Analysis ───────────────────────────────────────────

  Future<AnalysisResult> analyzeXray({
    required File imageFile,
    required int age,
    required String gender,
    required List<String> symptoms,
    required String duration,
  }) async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        imageFile.path,
        filename: 'xray_${DateTime.now().millisecondsSinceEpoch}.jpg',
      ),
      'age': age,
      'gender': gender,
      'symptoms': symptoms.join(','),
      'duration': duration,
    });

    final response = await _dio.post('/ml/analyze', data: formData);
    return AnalysisResult.fromJson(response.data);
  }

  // ─── Vitals ─────────────────────────────────────────────────

  Future<VitalsResult> submitVitals({
    required List<double> redSignal,
    required List<double> blueSignal,
    required double duration,
    required String userId,
  }) async {
    final response = await _dio.post('/ml/vitals', data: {
      'red_signal': redSignal.take(100).toList(), // Send a summary
      'blue_signal': blueSignal.take(100).toList(),
      'duration': duration,
      'user_id': userId,
    });
    return VitalsResult.fromJson(response.data);
  }

  // ─── Records ────────────────────────────────────────────────

  Future<List<HealthRecord>> getRecords({String? userId}) async {
    final response = await _dio.get('/records', queryParameters: {
      if (userId != null) 'user_id': userId,
    });
    final List<dynamic> data = response.data;
    return data.map((e) => HealthRecord.fromJson(e)).toList();
  }

  Future<HealthRecord> saveRecord(HealthRecord record) async {
    final response = await _dio.post('/records', data: record.toJson());
    return HealthRecord.fromJson(response.data);
  }

  Future<Map<String, dynamic>> getDashboard({required int patientId}) async {
    final response = await _dio.get('/dashboard/$patientId');
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> refreshPatient({required int patientId}) async {
    final response = await _dio.post('/refresh/$patientId');
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<int> createPatient({
    String? externalId,
    String? name,
    int? age,
    String? gender,
  }) async {
    final response = await _dio.post('/patients', data: {
      'external_id': externalId,
      'name': name,
      'age': age,
      'gender': gender,
    });
    return response.data['id'] as int;
  }

  Future<Map<String, dynamic>> uploadPatientData({
    required int patientId,
    File? xrayFile,
    File? prescriptionPdf,
    List<File> reports = const [],
    Map<String, dynamic> symptoms = const {},
  }) async {
    final formData = FormData.fromMap({
      'symptoms': jsonEncode(symptoms),
      if (xrayFile != null)
        'xray': await MultipartFile.fromFile(xrayFile.path, filename: xrayFile.path.split(Platform.pathSeparator).last),
      if (prescriptionPdf != null)
        'prescription_pdf': await MultipartFile.fromFile(
          prescriptionPdf.path,
          filename: prescriptionPdf.path.split(Platform.pathSeparator).last,
        ),
      if (reports.isNotEmpty)
        'reports': [
          for (final report in reports)
            await MultipartFile.fromFile(report.path, filename: report.path.split(Platform.pathSeparator).last),
        ],
    });
    final response = await _dio.post('/upload/$defaultPatientId', data: formData);
    dashboardRefreshTick.value++;
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> saveSpO2({
    int patientId = defaultPatientId,
    required double spo2,
    double? heartRate,
  }) async {
    final response = await _dio.post('/spo2', data: {
      'patient_id': defaultPatientId,
      'spo2': spo2,
      if (heartRate != null) 'heart_rate': heartRate,
      'symptoms': {'source': 'camera_vitals'},
    });
    dashboardRefreshTick.value++;
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> addMedicine({
    required int patientId,
    required String name,
    String? dosage,
    String? timing,
  }) async {
    final response = await _dio.post('/patients/$defaultPatientId/medicines', data: {
      'name': name,
      if (dosage != null) 'dosage': dosage,
      if (timing != null) 'timing': timing,
    });
    return Map<String, dynamic>.from(response.data as Map);
  }

  // ─── Cough / Voice Analysis ─────────────────────────────────

  Future<Map<String, dynamic>> analyzeCough({
    required File audioFile,
  }) async {
    final formData = FormData.fromMap({
      'audio': await MultipartFile.fromFile(
        audioFile.path,
        filename: 'cough_${DateTime.now().millisecondsSinceEpoch}.wav',
      ),
      'patient_id': defaultPatientId,
    });
    final response = await _dio.post('/ml/cough', data: formData);
    return Map<String, dynamic>.from(response.data as Map);
  }

  // ─── Orchestrator ───────────────────────────────────────────

  Future<Map<String, dynamic>> orchestrateDiagnosis({
    required Map<String, dynamic> symptoms,
    required Map<String, dynamic> vitals,
    required Map<String, dynamic> voiceFeatures,
    String xrayPath = "",
    String pdfPath = "",
    String audioPath = "",
  }) async {
    final formData = FormData.fromMap({
      'symptoms': jsonEncode(symptoms),
      'vitals': jsonEncode(vitals),
      'voice_features': jsonEncode(voiceFeatures),
    });

    if (xrayPath.isNotEmpty && File(xrayPath).existsSync()) {
      formData.files.add(MapEntry(
        'xray',
        await MultipartFile.fromFile(xrayPath, filename: xrayPath.split('/').last),
      ));
    }
    
    if (pdfPath.isNotEmpty && File(pdfPath).existsSync()) {
      formData.files.add(MapEntry(
        'pdf',
        await MultipartFile.fromFile(pdfPath, filename: pdfPath.split('/').last),
      ));
    }

    if (audioPath.isNotEmpty && File(audioPath).existsSync()) {
      formData.files.add(MapEntry(
        'audio',
        await MultipartFile.fromFile(audioPath, filename: audioPath.split('/').last),
      ));
    }

    final response = await _dio.post('/ml/orchestrate', data: formData);
    return response.data as Map<String, dynamic>;
  }
}
