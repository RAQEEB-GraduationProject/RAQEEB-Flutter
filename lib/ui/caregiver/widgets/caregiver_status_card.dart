import 'package:flutter/material.dart';

import '../../../core/theme/app_styles.dart';
import '../../../core/utils/date_text.dart';
import '../../../core/utils/relationship_text.dart';
import '../../../data/models/care_status.dart';
import '../../../data/models/check_in.dart';
import '../../../l10n/app_localizations.dart';

/// Big coloured status card of the caregiver screens (designs "M-17 Caregiver Home" and
/// "M-17 Caregiver Check-in Result"): Green / Yellow / Orange / Red / Missing check-in.
///
/// The designs' vital-sign tiles (temperature, SpO2, BP) are replaced by check-in tiles:
/// number of symptoms, highest CTCAE grade, and the alert state (none / sent / reviewed).
class CaregiverStatusCard extends StatelessWidget {
  final CareStatus status;
  final String patientName;

  /// The check-in the card is about (today's latest, or the one opened). Null when missing.
  final CheckInResult? checkIn;

  /// Most recent check-in of any day (for "Last check-in: …" when today's is missing).
  final DateTime? lastCheckInAt;

  /// Show the long explanation (result screen) instead of the short "last check-in" line (home).
  final bool showBody;

  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final IconData secondaryIcon;
  final VoidCallback? onSecondary;

  const CaregiverStatusCard({
    super.key,
    required this.status,
    required this.patientName,
    this.checkIn,
    this.lastCheckInAt,
    this.showBody = false,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.secondaryIcon = Icons.call_rounded,
    this.onSecondary,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final fg = status.onGradient;
    final c = checkIn;

    final title = switch (status) {
      CareStatus.green => l.cgTitleGreen,
      CareStatus.yellow => l.cgTitleYellow,
      CareStatus.orange => l.cgTitleOrange,
      CareStatus.red => l.cgTitleRed,
      CareStatus.missing => l.cgTitleMissing,
    };

    final body = switch (status) {
      CareStatus.green => l.cgResultBodyGreen,
      CareStatus.yellow => l.cgResultBodyYellow,
      CareStatus.orange => l.cgResultBodyOrange,
      CareStatus.red => l.cgResultBodyRed,
      CareStatus.missing => l.cgMissingBody(patientName),
    };

    final action = switch (status) {
      CareStatus.green => l.cgActionGreen,
      CareStatus.yellow => l.cgActionYellow,
      CareStatus.orange => l.cgActionOrange,
      CareStatus.red => l.cgActionRed,
      CareStatus.missing => null,
    };

    final last = lastCheckInAt == null ? l.cgNoCheckinYet : l.cgLastCheckin(shortDateTime(context, lastCheckInAt));

    final alertText = c?.alert == null
        ? l.cgAlertNone
        : (c!.alert!.isAcknowledged ? l.cgAlertSeen : l.cgAlertSent);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: status.gradient,
        ),
        boxShadow: [
          BoxShadow(color: status.gradient.last.withValues(alpha: 0.3), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: fg.withValues(alpha: 0.18),
                child: Icon(status.icon, size: 18, color: status == CareStatus.missing ? status.color : fg),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  status.label(l),
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                    fontSize: 12,
                    letterSpacing: 0.6,
                    color: status == CareStatus.missing ? status.color : fg,
                  ),
                ),
              ),
              if (c?.submittedAt != null)
                Text(
                  shortDateTime(context, c!.submittedAt),
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11.5, letterSpacing: 0, color: fg),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 24, letterSpacing: -0.4, color: fg),
          ),
          const SizedBox(height: 6),
          Text(
            showBody || status == CareStatus.missing ? body : last,
            style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13.5, height: 1.45, color: fg.withValues(alpha: 0.9)),
          ),
          if (c != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(
                  isCaregiverCheckIn(c) ? Icons.volunteer_activism_outlined : Icons.person_outline_rounded,
                  size: 15,
                  color: fg.withValues(alpha: 0.85),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    submittedByText(l, c),
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 12, letterSpacing: 0, color: fg.withValues(alpha: 0.9)),
                  ),
                ),
              ],
            ),
          ],
          if (status == CareStatus.missing) ...[
            const SizedBox(height: 4),
            Text(
              last,
              style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, color: status.color),
            ),
          ],
          if (c != null) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: _Tile(label: l.cgSymptomsTile, value: '${c.symptoms.length}', fg: fg)),
                const SizedBox(width: 8),
                Expanded(
                  child: _Tile(
                    label: l.cgGradeTile,
                    value: c.overallGrade == null ? '—' : l.resultGradeLabel(c.overallGrade!),
                    fg: fg,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: _Tile(label: l.cgAlertTile, value: alertText, fg: fg)),
              ],
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: status == CareStatus.yellow ? 0.7 : 0.95),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    status == CareStatus.green ? Icons.task_alt_rounded : Icons.error_outline_rounded,
                    size: 18,
                    color: status.color,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      action,
                      style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 12.5, letterSpacing: 0, color: status.color),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: status == CareStatus.missing
                      ? const Color(0xFFF06A99)
                      : (status == CareStatus.yellow ? const Color(0xFF4A2A04) : Colors.white),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
                onPressed: onAction,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        actionLabel!.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppStyles.jakartaBoldCharcoal14.copyWith(
                          fontSize: 13.5,
                          letterSpacing: 0.3,
                          color: status == CareStatus.missing || status == CareStatus.yellow
                              ? Colors.white
                              : status.gradient.last,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: status == CareStatus.missing || status == CareStatus.yellow ? Colors.white : status.gradient.last,
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (secondaryLabel != null && onSecondary != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC8F48D),
                  foregroundColor: const Color(0xFF1F3B0A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: onSecondary,
                icon: Icon(secondaryIcon, size: 18),
                label: Text(secondaryLabel!, style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13.5, letterSpacing: 0)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final String label;
  final String value;
  final Color fg;

  const _Tile({required this.label, required this.value, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: fg.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 9.5, letterSpacing: 0.4, color: fg.withValues(alpha: 0.85)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 16, letterSpacing: -0.2, color: fg),
          ),
        ],
      ),
    );
  }
}
