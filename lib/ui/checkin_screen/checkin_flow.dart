import '../home_screen/widgets/evening_checkin_card.dart' show Mood;

/// Settings shared by every step of the check-in (symptoms → questions → review → result).
///
/// The same screens are used by:
///   - the patient (onBehalf = false)
///   - a caregiver reporting for the patient (onBehalf = true, patientName = "Fatima")
/// The backend accepts both: POST /api/Patients/{patientId}/checkins allows the Patient
/// (own profile) and the Caregiver (assigned patient). The patient id is resolved by
/// PatientService (login patientId, or the patient selected in the caregiver app).
/// A caregiver's check-in is saved on the patient like the patient's own, labelled
/// "reported by <caregiver> (<relationship>)".
class CheckinFlow {
  /// Mood picked on the patient Home (null for caregivers / not picked).
  /// TODO(mobile team): the backend has no mood field yet – send it when it does.
  final Mood? mood;

  final bool onBehalf;

  /// First name of the patient, used in the caregiver texts ("How is Fatima feeling?").
  final String patientName;

  /// Caregiver's relationship to the patient ("Daughter" …), null when not set.
  final String? relationship;

  const CheckinFlow({this.mood, this.onBehalf = false, this.patientName = '', this.relationship});

  /// Number of steps shown in the progress header: 1 symptoms, 2 questions, 3 review.
  static const int totalSteps = 3;
}
