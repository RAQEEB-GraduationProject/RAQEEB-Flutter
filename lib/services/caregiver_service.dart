import '../core/utils/date_text.dart';
import '../data/models/care_status.dart';
import '../data/models/caregiver_patient.dart';
import '../data/models/check_in.dart';
import '../data/models/patient_profile.dart';
import 'api_service.dart';
import 'auth_service.dart';
import 'checkin_service.dart';
import 'patient_service.dart';

/// Everything the caregiver app needs, from real backend data:
///
///   GET /api/Caregivers/me/patients                 → all patients this caregiver looks after
///                                                     (relationship, primary, today's status, alerts)
///   GET /api/Patients/{id}/overview                 → name, phone, MRN, age, care team (+ phones)
///   GET /api/Patients/{id}/chemotherapy             → "Chemotherapy Cycle 3 • Day 5"
///   GET /api/Patients/{id}/treatments               → current medication
///   GET /api/Patients/{id}/checkins?days=30         → today's status, last check-in, alerts
///
/// A caregiver can look after SEVERAL patients. One of them is "selected" (saved on the phone);
/// all tabs show the selected patient, and the switcher (CaregiverPatientPicker) changes it.
///
/// The caregiver is the patient's supervisor: a check-in the caregiver sends is saved on the
/// patient exactly like the patient's own (same grading, same alerts), only labelled
/// "reported by <caregiver> (<relationship>)".
///
/// Status rules:
///   no check-in today                → CareStatus.missing ("Missing check-in")
///   otherwise today's latest result  → green / yellow / orange / red (see care_status.dart)
class CaregiverDashboard {
  final PatientProfile profile;
  final List<CheckInResult> history; // newest first

  /// Every patient of this caregiver (the backend sorts: needing attention first).
  final List<CaregiverPatient> patients;

  /// The caregiver's link to the selected patient (relationship, primary flag).
  final CaregiverPatient? link;

  const CaregiverDashboard({
    required this.profile,
    required this.history,
    this.patients = const [],
    this.link,
  });

  /// Latest check-in sent today (by the patient or the caregiver), or null.
  CheckInResult? get today {
    for (final c in history) {
      if (isToday(c.checkInDate)) return c;
    }
    return null;
  }

  DateTime? get lastCheckInAt => history.isEmpty ? null : history.first.submittedAt;

  CareStatus get status => today == null ? CareStatus.missing : CareStatusX.fromCheckIn(today);

  /// Alerts of the last 30 days not yet acknowledged by a doctor / nurse.
  List<CheckInResult> get activeAlerts =>
      history.where((c) => c.alert != null && !c.alert!.isAcknowledged).toList();

  /// All check-ins that created an alert (newest first).
  List<CheckInResult> get alertCheckIns => history.where((c) => c.alert != null).toList();

  /// First name for the texts ("How is Fatima feeling?").
  String get patientFirstName {
    final parts = profile.patient.displayName.split(RegExp(r'\s+'));
    return parts.isEmpty ? profile.patient.displayName : parts.first;
  }

  /// True when the caregiver looks after more than one patient (shows the switcher).
  bool get hasSeveralPatients => patients.length > 1;

  /// The OTHER patients that need attention (alerts / missing check-in) – badge on the switcher.
  int get otherPatientsNeedingAttention =>
      patients.where((p) => p.patientId != profile.patient.id && p.needsAttention).length;
}

class CaregiverService {
  final _api = ApiService();
  final _auth = AuthService();
  final _patients = PatientService();
  final _checkIns = CheckInService();

  /// GET /api/Caregivers/me/patients – active links only.
  Future<List<CaregiverPatient>> getMyPatients() async {
    final data = await _api.getData('/api/Caregivers/me/patients');
    final list = data is Map<String, dynamic> ? data['patients'] : null;
    return ((list as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(CaregiverPatient.fromJson)
        .toList();
  }

  /// Loads the selected patient. Null when no patient is assigned to this caregiver.
  ///
  /// The list is fetched first, so the app always follows the dashboard:
  /// if the admin removed the selected patient, the app moves to the first remaining one.
  Future<CaregiverDashboard?> load({bool refresh = false}) async {
    final patients = await getMyPatients();
    if (patients.isEmpty) {
      await _patients.clearSelectedPatient();
      return null;
    }

    final selected = await _auth.patientId;
    var link = _find(patients, selected);
    if (link == null) {
      link = patients.first;
      await _patients.selectPatient(link.patientId);
      refresh = true; // the cached profile belonged to another patient
    }

    final profile = await _patients.getProfile(refresh: refresh);
    if (profile == null) return null;
    final history = await _checkIns.getHistory(days: 30);

    return CaregiverDashboard(profile: profile, history: history, patients: patients, link: link);
  }

  /// Switch to another patient (patient switcher). Call load(refresh: true) afterwards.
  Future<void> switchTo(String patientId) => _patients.selectPatient(patientId);

  static CaregiverPatient? _find(List<CaregiverPatient> list, String? patientId) {
    if (patientId == null || patientId.isEmpty) return null;
    for (final p in list) {
      if (p.patientId.toLowerCase() == patientId.toLowerCase()) return p;
    }
    return null;
  }
}
