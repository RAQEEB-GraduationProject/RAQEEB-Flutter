import 'care_status.dart';

/// One item of GET /api/Caregivers/me/patients – a patient this caregiver looks after.
///
/// A caregiver can look after several patients (assigned by the hospital admin on the
/// dashboard). The list comes sorted by the backend: patients needing attention first
/// (active alerts, then no check-in today), then by name.
class CaregiverPatient {
  final String assignmentId;
  final String patientId;
  final String name;
  final String? medicalRecordNumber;
  final int? age;
  final String? diagnosis;
  final bool patientIsActive;

  /// The caregiver's relationship to this patient ("Daughter", "Son" …) – may be null.
  final String? relationship;

  /// True when this caregiver is the patient's main contact.
  final bool isPrimaryCaregiver;

  final DateTime? assignedAt;
  final DateTime? lastCheckInAt;

  /// Risk level of today's latest check-in (None / Low / Moderate / High / Urgent),
  /// null = no check-in today.
  final String? todayRiskLevel;

  /// Alerts of the last 30 days not yet reviewed by a doctor / nurse.
  final int activeAlertCount;

  const CaregiverPatient({
    required this.assignmentId,
    required this.patientId,
    required this.name,
    required this.patientIsActive,
    required this.isPrimaryCaregiver,
    required this.activeAlertCount,
    this.medicalRecordNumber,
    this.age,
    this.diagnosis,
    this.relationship,
    this.assignedAt,
    this.lastCheckInAt,
    this.todayRiskLevel,
  });

  /// Same colours as the home: no check-in today → missing, otherwise from the risk level.
  CareStatus get status =>
      todayRiskLevel == null ? CareStatus.missing : CareStatusX.fromRiskLevel(todayRiskLevel!);

  /// Shown with a red badge in the patient switcher.
  bool get needsAttention =>
      activeAlertCount > 0 || status == CareStatus.missing || status == CareStatus.orange || status == CareStatus.red;

  String get firstName {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.isEmpty || parts.first.isEmpty ? name : parts.first;
  }

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    final first = parts.first.substring(0, 1);
    final last = parts.length > 1 ? parts.last.substring(0, 1) : '';
    return (first + last).toUpperCase();
  }

  factory CaregiverPatient.fromJson(Map<String, dynamic> j) => CaregiverPatient(
        assignmentId: '${j['assignmentId'] ?? ''}',
        patientId: '${j['patientId'] ?? ''}',
        name: '${j['name'] ?? ''}',
        medicalRecordNumber: _str(j['medicalRecordNumber']),
        age: (j['age'] as num?)?.toInt(),
        diagnosis: _str(j['diagnosis']),
        patientIsActive: j['patientIsActive'] != false,
        relationship: _str(j['relationship']),
        isPrimaryCaregiver: j['isPrimaryCaregiver'] == true,
        assignedAt: DateTime.tryParse('${j['assignedAt'] ?? ''}'),
        lastCheckInAt: DateTime.tryParse('${j['lastCheckInAt'] ?? ''}'),
        todayRiskLevel: _str(j['todayRiskLevel']),
        activeAlertCount: (j['activeAlertCount'] as num?)?.toInt() ?? 0,
      );
}

String? _str(dynamic v) {
  final s = v?.toString().trim();
  return (s == null || s.isEmpty) ? null : s;
}
