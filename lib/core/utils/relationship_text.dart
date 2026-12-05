import '../../data/models/check_in.dart';
import '../../l10n/app_localizations.dart';

/// Relationship values sent by the backend (caregiver ↔ patient):
/// Spouse, Son, Daughter, Mother, Father, Sibling, Relative, Friend, Other.
/// Returns the translated word, or null when the relationship is not set.
String? relationshipLabel(AppLocalizations l, String? relationship) {
  if (relationship == null || relationship.trim().isEmpty) return null;
  return switch (relationship.trim().toLowerCase()) {
    'spouse' => l.relSpouse,
    'son' => l.relSon,
    'daughter' => l.relDaughter,
    'mother' => l.relMother,
    'father' => l.relFather,
    'sibling' => l.relSibling,
    'relative' => l.relRelative,
    'friend' => l.relFriend,
    'other' => l.relOther,
    _ => relationship,
  };
}

/// "Reported by Sara (Daughter)" for a check-in a caregiver sent for the patient,
/// "Sent by the patient" otherwise.
String submittedByText(AppLocalizations l, CheckInResult c) {
  if (!isCaregiverCheckIn(c)) return l.reportedByPatient;

  final name = c.submittedByName.trim().isEmpty ? l.meRoleCaregiver : c.submittedByName.trim();
  final rel = relationshipLabel(l, c.submittedByRelationship);
  return rel == null ? l.reportedByCaregiver(name) : l.reportedByCaregiverRel(name, rel);
}

/// True when a caregiver sent the check-in for the patient.
bool isCaregiverCheckIn(CheckInResult c) =>
    c.onBehalfOfPatient || (c.submittedByRole?.toLowerCase() == 'caregiver');
