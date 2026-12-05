import '../data/models/patient_profile.dart';
import 'api_exception.dart';
import 'api_service.dart';
import 'auth_service.dart';

/// Loads the logged-in patient's data for the Profile (and Home) screens.
class PatientService {
  final ApiService _api = ApiService();
  final AuthService _auth = AuthService();

  // Simple in-memory cache for the session (cleared by refresh: true).
  static PatientProfile? _cache;

  /// Patient id to use in every /api/Patients/{patientId}/... call.
  ///
  /// - Patient account → the `patientId` saved at login.
  /// - Caregiver account → the patient currently selected in the caregiver app
  ///   (CaregiverService keeps it valid: it re-checks GET /api/Caregivers/me/patients
  ///   on every load and switches to another patient if the admin removed the link).
  ///   Nothing selected yet → the first patient of GET /api/Caregivers/me/patients
  ///   (patients needing attention come first).
  ///
  /// Returns null when no patient is linked to the account.
  Future<String?> resolvePatientId() async {
    final saved = await _auth.patientId;
    if (saved != null && saved.isNotEmpty) return saved;

    if (await _auth.role != 'Caregiver') return null;

    final data = await _api.getData('/api/Caregivers/me/patients');
    final list = data is Map<String, dynamic> ? data['patients'] : null;
    if (list is List && list.isNotEmpty && list.first is Map<String, dynamic>) {
      final id = '${(list.first as Map<String, dynamic>)['patientId'] ?? ''}';
      if (id.isNotEmpty) {
        await _auth.savePatientId(id);
        return id;
      }
    }
    return null;
  }

  /// Caregiver app: switch to another patient. Every screen that calls
  /// resolvePatientId() (profile, check-in, history) then uses this patient.
  Future<void> selectPatient(String patientId) async {
    await _auth.savePatientId(patientId);
    clearCache();
  }

  /// Caregiver app: forget the selected patient (e.g. the admin removed the link).
  Future<void> clearSelectedPatient() async {
    await _auth.clearPatientId();
    clearCache();
  }

  /// Profile = overview (patient + care team) + chemotherapy + treatments.
  ///
  /// The three calls run in parallel. Overview is required; chemotherapy and
  /// treatments are optional (if they fail or are empty, those fields show "Not assigned").
  Future<PatientProfile?> getProfile({bool refresh = false}) async {
    if (!refresh && _cache != null) return _cache;

    final patientId = await resolvePatientId();
    if (patientId == null) return null;

    final results = await Future.wait<dynamic>([
      _api.getData('/api/Patients/$patientId/overview'),
      _optional(() => _api.getData('/api/Patients/$patientId/chemotherapy')),
      _optional(() => _api.getData('/api/Patients/$patientId/treatments')),
    ]);

    final overview = results[0] as Map<String, dynamic>;
    final careTeam = (overview['careTeam'] as Map<String, dynamic>?) ?? const {};

    final chemo = (results[1] is List ? results[1] as List : const [])
        .whereType<Map<String, dynamic>>()
        .map(ChemotherapyRecord.fromJson)
        .toList();

    final treatments = (results[2] is List ? results[2] as List : const [])
        .whereType<Map<String, dynamic>>()
        .map(TreatmentRecord.fromJson)
        .where((t) => t.isActive)
        .toList();

    // Active chemotherapy first; otherwise the most recent record.
    ChemotherapyRecord? currentChemo;
    if (chemo.isNotEmpty) {
      final active = chemo.where((c) => c.isActive).toList();
      final pool = active.isNotEmpty ? active : chemo;
      pool.sort((a, b) => (b.startDate ?? DateTime(1900)).compareTo(a.startDate ?? DateTime(1900)));
      currentChemo = pool.first;
    }

    _cache = PatientProfile(
      patient: PatientInfo.fromJson(overview['patient'] as Map<String, dynamic>),
      doctor: CareTeamPerson.fromJson(careTeam['treatingDoctor']),
      nurse: CareTeamPerson.fromJson(careTeam['nurse']),
      caregiver: CareTeamPerson.fromJson(careTeam['primaryCaregiver']),
      caregivers: ((careTeam['caregivers'] as List?) ?? const [])
          .map(CareTeamPerson.fromJson)
          .whereType<CareTeamPerson>()
          .toList(),
      chemotherapy: currentChemo,
      activeTreatments: treatments,
    );
    return _cache;
  }

  /// Clear the cache (call on logout).
  static void clearCache() => _cache = null;

  // Optional data: a failure (except an expired session) becomes "no data".
  Future<dynamic> _optional(Future<dynamic> Function() call) async {
    try {
      return await call();
    } on UnauthorizedException {
      rethrow;
    } on ApiException {
      return null;
    }
  }
}
