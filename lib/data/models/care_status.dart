import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import 'check_in.dart';

/// The colour status used by the designs (Green / Yellow / Orange / Red) plus "Missing".
///
/// Mapping from the backend's check-in result (CTCAE rule engine):
///   riskLevel None                       → green   (no concerning symptom)
///   riskLevel Low / Moderate (grade 1-2) → yellow  (self-care, no alert)
///   riskLevel High (grade 3)             → orange  (backend created a "High" alert)
///   riskLevel Urgent (warning sign)      → red     (backend created an "Urgent" alert)
///   no check-in today                    → missing (caregiver home only)
enum CareStatus { green, yellow, orange, red, missing }

extension CareStatusX on CareStatus {
  static CareStatus fromCheckIn(CheckInResult? r) {
    if (r == null) return CareStatus.green;
    return fromRiskLevel(r.riskLevel);
  }

  static CareStatus fromRiskLevel(String riskLevel) => switch (riskLevel.toLowerCase()) {
        'urgent' => CareStatus.red,
        'high' => CareStatus.orange,
        'moderate' || 'low' => CareStatus.yellow,
        _ => CareStatus.green,
      };

  /// Main (text / icon) colour.
  Color get color => switch (this) {
        CareStatus.green => AppColors.stableGreen,
        CareStatus.yellow => AppColors.attentionYellow,
        CareStatus.orange => AppColors.highRiskOrange,
        CareStatus.red || CareStatus.missing => AppColors.criticalRed,
      };

  /// Light background (patient result card).
  Color get background => switch (this) {
        CareStatus.green => AppColors.stableGreenBg,
        CareStatus.yellow => AppColors.attentionYellowBg,
        CareStatus.orange => AppColors.highRiskOrangeBg,
        CareStatus.red || CareStatus.missing => AppColors.criticalRedBg,
      };

  /// Strong gradient (caregiver home status card).
  List<Color> get gradient => switch (this) {
        CareStatus.green => const [Color(0xFF237A43), Color(0xFF155C2E)],
        CareStatus.yellow => const [Color(0xFFFFEDB3), Color(0xFFFCD34D)],
        CareStatus.orange => const [Color(0xFFD9541A), Color(0xFFA83A0E)],
        CareStatus.red => const [Color(0xFFE0245E), Color(0xFFB0123F)],
        CareStatus.missing => const [Color(0xFFFFF1F1), Color(0xFFFFE1E1)],
      };

  /// Text colour on top of [gradient].
  Color get onGradient => switch (this) {
        CareStatus.yellow => const Color(0xFF4A2A04),
        CareStatus.missing => AppColors.charcoal,
        _ => Colors.white,
      };

  IconData get icon => switch (this) {
        CareStatus.green => Icons.check_circle_rounded,
        CareStatus.yellow => Icons.warning_amber_rounded,
        CareStatus.orange => Icons.warning_amber_rounded,
        CareStatus.red => Icons.error_rounded,
        CareStatus.missing => Icons.error_rounded,
      };

  /// "GREEN • STABLE" …
  String label(AppLocalizations l) => switch (this) {
        CareStatus.green => l.statusGreen,
        CareStatus.yellow => l.statusYellow,
        CareStatus.orange => l.statusOrange,
        CareStatus.red => l.statusRed,
        CareStatus.missing => l.statusMissing,
      };

  /// Short pill: "STABLE" …
  String shortLabel(AppLocalizations l) => switch (this) {
        CareStatus.green => l.statusShortStable,
        CareStatus.yellow => l.statusShortAttention,
        CareStatus.orange => l.statusShortHigh,
        CareStatus.red => l.statusShortCritical,
        CareStatus.missing => l.statusMissing,
      };
}
