// Result of POST /api/Patients/{patientId}/checkins (201) and items of
// GET /api/Patients/{patientId}/checkins (history). The backend grades the answers
// (CTCAE rule engine) - the app only shows the result.

class CheckInResult {
  final String checkInId;
  final String patientId;
  final DateTime? checkInDate; // day in Cairo
  final DateTime? submittedAt; // UTC
  final String submittedByName;

  /// Who sent it: "Patient" or "Caregiver" (null for very old check-ins).
  final String? submittedByRole;

  /// Caregiver's relationship to the patient ("Daughter" …), null for the patient.
  final String? submittedByRelationship;

  /// True when a caregiver sent it for the patient. It still counts as the patient's
  /// check-in (same grading, same alerts) – it is only labelled "reported by …".
  final bool onBehalfOfPatient;
  final int? overallGrade; // 1-3, null = nothing graded
  final String riskLevel; // None / Low / Moderate / High / Urgent
  final bool hasUrgent;
  final CheckInAlert? alert; // null = no alert for the care team
  final List<CheckInSymptomResult> symptoms; // most serious first

  const CheckInResult({
    required this.checkInId,
    required this.patientId,
    required this.submittedByName,
    required this.riskLevel,
    required this.hasUrgent,
    required this.symptoms,
    this.submittedByRole,
    this.submittedByRelationship,
    this.onBehalfOfPatient = false,
    this.checkInDate,
    this.submittedAt,
    this.overallGrade,
    this.alert,
  });

  factory CheckInResult.fromJson(Map<String, dynamic> j) => CheckInResult(
        checkInId: '${j['checkInId'] ?? ''}',
        patientId: '${j['patientId'] ?? ''}',
        checkInDate: DateTime.tryParse('${j['checkInDate'] ?? ''}'),
        submittedAt: DateTime.tryParse('${j['submittedAt'] ?? ''}'),
        submittedByName: '${(j['submittedBy'] as Map?)?['name'] ?? ''}',
        submittedByRole: _str((j['submittedBy'] as Map?)?['role']),
        submittedByRelationship: _str((j['submittedBy'] as Map?)?['relationship']),
        onBehalfOfPatient: (j['submittedBy'] as Map?)?['onBehalfOfPatient'] == true,
        overallGrade: (j['overallGrade'] as num?)?.toInt(),
        riskLevel: '${j['riskLevel'] ?? 'None'}',
        hasUrgent: j['hasUrgent'] == true,
        alert: CheckInAlert.fromJson(j['alert']),
        symptoms: ((j['symptoms'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(CheckInSymptomResult.fromJson)
            .toList(),
      );
}

String? _str(dynamic v) {
  final s = v?.toString().trim();
  return (s == null || s.isEmpty) ? null : s;
}

/// Alert created for the care team by this check-in.
class CheckInAlert {
  final String alertId;
  final String severity; // High / Urgent
  final bool isAcknowledged; // true once a doctor / nurse has seen it

  const CheckInAlert({
    required this.alertId,
    required this.severity,
    required this.isAcknowledged,
  });

  bool get isUrgent => severity.toLowerCase() == 'urgent';

  static CheckInAlert? fromJson(dynamic j) {
    if (j is! Map<String, dynamic>) return null;
    return CheckInAlert(
      alertId: '${j['alertId'] ?? ''}',
      severity: '${j['severity'] ?? ''}',
      isAcknowledged: j['isAcknowledged'] == true,
    );
  }
}

class CheckInSymptomResult {
  final String code;
  final String nameEn;
  final String nameAr;
  final int? grade;
  final String riskLevel;
  final bool isUrgent;
  final List<CheckInAnswerResult> answers;

  const CheckInSymptomResult({
    required this.code,
    required this.nameEn,
    required this.nameAr,
    required this.riskLevel,
    required this.isUrgent,
    required this.answers,
    this.grade,
  });

  String name(bool arabic) => arabic && nameAr.isNotEmpty ? nameAr : nameEn;

  factory CheckInSymptomResult.fromJson(Map<String, dynamic> j) => CheckInSymptomResult(
        code: '${j['code'] ?? ''}',
        nameEn: '${j['nameEn'] ?? ''}',
        nameAr: '${j['nameAr'] ?? ''}',
        grade: (j['grade'] as num?)?.toInt(),
        riskLevel: '${j['riskLevel'] ?? 'None'}',
        isUrgent: j['isUrgent'] == true,
        answers: ((j['answers'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(CheckInAnswerResult.fromJson)
            .toList(),
      );
}

/// One answer exactly as the patient saw it (question + chosen label, EN and AR).
class CheckInAnswerResult {
  final String questionId;
  final int order;
  final String questionTextEn;
  final String questionTextAr;
  final String value;
  final String answerLabelEn;
  final String answerLabelAr;

  const CheckInAnswerResult({
    required this.questionId,
    required this.order,
    required this.questionTextEn,
    required this.questionTextAr,
    required this.value,
    required this.answerLabelEn,
    required this.answerLabelAr,
  });

  String question(bool arabic) => arabic && questionTextAr.isNotEmpty ? questionTextAr : questionTextEn;

  String answer(bool arabic) => arabic && answerLabelAr.isNotEmpty ? answerLabelAr : answerLabelEn;

  factory CheckInAnswerResult.fromJson(Map<String, dynamic> j) => CheckInAnswerResult(
        questionId: '${j['questionId'] ?? ''}',
        order: (j['order'] as num?)?.toInt() ?? 0,
        questionTextEn: '${j['questionTextEn'] ?? ''}',
        questionTextAr: '${j['questionTextAr'] ?? ''}',
        value: '${j['value'] ?? ''}',
        answerLabelEn: '${j['answerLabelEn'] ?? ''}',
        answerLabelAr: '${j['answerLabelAr'] ?? ''}',
      );
}
