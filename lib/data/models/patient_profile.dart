// Models for the Profile screen.
//
// Sources (all with the login token, a patient can only read their own record):
//   GET /api/Patients/{patientId}/overview      → patient + careTeam
//   GET /api/Patients/{patientId}/chemotherapy  → chemotherapy records (protocol, cycles)
//   GET /api/Patients/{patientId}/treatments    → medications (clinical regimen)
//
// Every field the backend may not have yet is nullable. The UI shows "Not assigned"
// (l.notAssigned) for null values, so nothing breaks while the hospital fills the data.

/// `data.patient` of the overview (same object as GET /api/Patients/{id}).
class PatientInfo {
  final String id; // patient profile id (GUID)
  final String userId; // login account id
  final String userName;
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final DateTime? dateOfBirth;
  final int? age; // calculated by the backend from dateOfBirth
  final String? gender;
  final String? bloodGroup;
  final String? medicalRecordNumber;
  final String? diagnosis;
  final String? stage;
  final String? treatment; // free text set by the hospital (e.g. "AC chemotherapy")
  final String? protocol; // free text set by the hospital (e.g. "AC")
  final String? riskLevel;
  final bool isActive;

  const PatientInfo({
    required this.id,
    required this.userId,
    required this.userName,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.dateOfBirth,
    this.age,
    this.gender,
    this.bloodGroup,
    this.medicalRecordNumber,
    this.diagnosis,
    this.stage,
    this.treatment,
    this.protocol,
    this.riskLevel,
    this.isActive = true,
  });

  /// Name to show: full name, otherwise the username.
  String get displayName =>
      (fullName != null && fullName!.trim().isNotEmpty) ? fullName!.trim() : userName;

  /// Two letters for the avatar, e.g. "Fatima Al-Otaibi" → "FA".
  String get initials {
    final parts = displayName.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }

  /// Short, readable patient id for the badge (first 8 characters of the GUID).
  String get shortId => id.length >= 8 ? id.substring(0, 8).toUpperCase() : id.toUpperCase();

  factory PatientInfo.fromJson(Map<String, dynamic> j) => PatientInfo(
        id: '${j['id'] ?? ''}',
        userId: '${j['userId'] ?? ''}',
        userName: '${j['userName'] ?? ''}',
        fullName: _str(j['fullName']),
        email: _str(j['email']),
        phoneNumber: _str(j['phoneNumber']),
        dateOfBirth: DateTime.tryParse('${j['dateOfBirth'] ?? ''}'),
        age: (j['age'] as num?)?.toInt(),
        gender: _str(j['gender']),
        bloodGroup: _str(j['bloodGroup']),
        medicalRecordNumber: _str(j['medicalRecordNumber']),
        diagnosis: _str(j['diagnosis']),
        stage: _str(j['stage']),
        treatment: _str(j['treatment']),
        protocol: _str(j['protocol']),
        riskLevel: _str(j['riskLevel']),
        isActive: j['isActive'] != false,
      );
}

/// One member of `data.careTeam` (treatingDoctor / nurse / primaryCaregiver).
class CareTeamPerson {
  final String userId;
  final String userName;
  final String? fullName;
  final String? phoneNumber;
  final String role; // Doctor / Nurse / Caregiver

  /// Caregivers only: relationship to the patient ("Daughter" …) and the primary flag.
  final String? relationship;
  final bool isPrimaryCaregiver;

  const CareTeamPerson({
    required this.userId,
    required this.userName,
    required this.role,
    this.fullName,
    this.phoneNumber,
    this.relationship,
    this.isPrimaryCaregiver = false,
  });

  String get displayName =>
      (fullName != null && fullName!.trim().isNotEmpty) ? fullName!.trim() : userName;

  static CareTeamPerson? fromJson(dynamic j) {
    if (j is! Map<String, dynamic>) return null;
    return CareTeamPerson(
      userId: '${j['userId'] ?? ''}',
      userName: '${j['userName'] ?? ''}',
      fullName: _str(j['fullName']),
      phoneNumber: _str(j['phoneNumber']),
      role: '${j['role'] ?? ''}',
      relationship: _str(j['relationship']),
      isPrimaryCaregiver: j['isPrimaryCaregiver'] == true,
    );
  }
}

/// Item of GET /api/Patients/{patientId}/chemotherapy.
class ChemotherapyRecord {
  final String id;
  final String protocolName;
  final DateTime? startDate;
  final int totalCycles;
  final int currentCycle;
  final int currentCycleDay;
  final String? doseAdjustment;
  final String treatmentStatus; // Active / Completed / On Hold
  final String? notes;

  const ChemotherapyRecord({
    required this.id,
    required this.protocolName,
    required this.totalCycles,
    required this.currentCycle,
    required this.currentCycleDay,
    required this.treatmentStatus,
    this.startDate,
    this.doseAdjustment,
    this.notes,
  });

  bool get isActive => treatmentStatus.toLowerCase() == 'active';

  factory ChemotherapyRecord.fromJson(Map<String, dynamic> j) => ChemotherapyRecord(
        id: '${j['id'] ?? ''}',
        protocolName: '${j['protocolName'] ?? ''}',
        startDate: DateTime.tryParse('${j['startDate'] ?? ''}'),
        totalCycles: (j['totalCycles'] as num?)?.toInt() ?? 0,
        currentCycle: (j['currentCycle'] as num?)?.toInt() ?? 0,
        currentCycleDay: (j['currentCycleDay'] as num?)?.toInt() ?? 0,
        doseAdjustment: _str(j['doseAdjustment']),
        treatmentStatus: '${j['treatmentStatus'] ?? ''}',
        notes: _str(j['notes']),
      );
}

/// Item of GET /api/Patients/{patientId}/treatments (a medication of the regimen).
class TreatmentRecord {
  final String id;
  final String medicationName;
  final String? dose;
  final String? frequency;
  final String? route;
  final String status; // Active / Discontinued

  const TreatmentRecord({
    required this.id,
    required this.medicationName,
    required this.status,
    this.dose,
    this.frequency,
    this.route,
  });

  bool get isActive => status.toLowerCase() == 'active';

  /// e.g. "Doxorubicin 60 mg/m² (IV, every 21 days)".
  String get summary {
    final details = [route, frequency].whereType<String>().where((s) => s.isNotEmpty).join(', ');
    final withDose = dose != null && dose!.isNotEmpty ? '$medicationName $dose' : medicationName;
    return details.isEmpty ? withDose : '$withDose ($details)';
  }

  factory TreatmentRecord.fromJson(Map<String, dynamic> j) => TreatmentRecord(
        id: '${j['id'] ?? ''}',
        medicationName: '${j['medicationName'] ?? ''}',
        dose: _str(j['dose']),
        frequency: _str(j['frequency']),
        route: _str(j['route']),
        status: '${j['status'] ?? ''}',
      );
}

/// Everything the Profile screen needs, loaded together by PatientService.
class PatientProfile {
  final PatientInfo patient;
  final CareTeamPerson? doctor;
  final CareTeamPerson? nurse;
  /// Primary caregiver (careTeam.primaryCaregiver).
  final CareTeamPerson? caregiver;

  /// All active caregivers of the patient, primary first (careTeam.caregivers).
  final List<CareTeamPerson> caregivers;

  /// The current chemotherapy record (Active first, otherwise the latest one).
  final ChemotherapyRecord? chemotherapy;

  /// Active medications of the regimen.
  final List<TreatmentRecord> activeTreatments;

  const PatientProfile({
    required this.patient,
    this.doctor,
    this.nurse,
    this.caregiver,
    this.caregivers = const [],
    this.chemotherapy,
    this.activeTreatments = const [],
  });

  /// Protocol name: chemotherapy record first, then the patient's "protocol" field.
  String? get protocolName {
    final fromChemo = chemotherapy?.protocolName;
    if (fromChemo != null && fromChemo.isNotEmpty) return fromChemo;
    return patient.protocol;
  }

  /// Clinical regimen: active medications, then the patient's "treatment" field.
  String? get regimen {
    if (activeTreatments.isNotEmpty) {
      return activeTreatments.map((t) => t.summary).join(' + ');
    }
    return patient.treatment;
  }
}

String? _str(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}
