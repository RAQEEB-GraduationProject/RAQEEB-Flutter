import '../data/models/check_in.dart';
import '../data/models/symptom_definition.dart';
import 'api_service.dart';
import 'patient_service.dart';

/// Daily check-in: symptom questions, sending answers, history.
///
///   GET  /api/Symptoms                                   → questions (EN + AR)
///   POST /api/Patients/{patientId}/checkins              → graded result (201)
///   GET  /api/Patients/{patientId}/checkins?days=30      → history, newest first
///   GET  /api/Patients/{patientId}/checkins/{checkInId}  → one check-in
class CheckInService {
  final ApiService _api = ApiService();
  final PatientService _patients = PatientService();

  static SymptomLibrary? _library; // same for every patient → cached for the session

  Future<SymptomLibrary> getSymptoms({bool refresh = false}) async {
    if (!refresh && _library != null) return _library!;
    final data = await _api.getData('/api/Symptoms');
    _library = SymptomLibrary.fromJson(data as Map<String, dynamic>);
    return _library!;
  }

  /// Sends the check-in.
  ///
  /// [answers]: symptom code → (question id → value).
  /// Values are the option `value` (never the label) or an int for number questions.
  /// Every question of every selected symptom must be answered (else 400 INVALID_CHECKIN_ANSWERS).
  Future<CheckInResult> submit(Map<String, Map<String, Object>> answers) async {
    final patientId = await _requirePatientId();

    final body = {
      'symptoms': answers.entries
          .map((s) => {
                'code': s.key,
                'answers': s.value.entries
                    .map((a) => {'questionId': a.key, 'value': a.value})
                    .toList(),
              })
          .toList(),
    };

    final data = await _api.postData('/api/Patients/$patientId/checkins', body);
    return CheckInResult.fromJson(data as Map<String, dynamic>);
  }

  /// Check-ins of the last [days] days (1-365), newest first.
  Future<List<CheckInResult>> getHistory({int days = 30}) async {
    final patientId = await _requirePatientId();
    final data = await _api.getData(
      '/api/Patients/$patientId/checkins',
      query: {'days': '$days'},
    );
    final list = (data as Map<String, dynamic>)['checkIns'] as List? ?? const [];
    return list.whereType<Map<String, dynamic>>().map(CheckInResult.fromJson).toList();
  }

  Future<CheckInResult> getCheckIn(String checkInId) async {
    final patientId = await _requirePatientId();
    final data = await _api.getData('/api/Patients/$patientId/checkins/$checkInId');
    return CheckInResult.fromJson(data as Map<String, dynamic>);
  }

  /// True if a check-in was already sent today (Cairo day, as decided by the backend).
  Future<bool> hasCheckInToday() async {
    final today = await getHistory(days: 1);
    return today.isNotEmpty;
  }

  Future<String> _requirePatientId() async {
    final id = await _patients.resolvePatientId();
    if (id == null) {
      throw StateError('No patient profile is linked to this account.');
    }
    return id;
  }
}
