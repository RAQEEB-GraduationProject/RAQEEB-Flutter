import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/date_text.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/care_status.dart';
import '../../data/models/check_in.dart';
import '../../l10n/app_localizations.dart';
import '../../services/caregiver_service.dart';
import '../checkin_result_screen/checkin_result_screen.dart';
import '../checkin_screen/checkin_flow.dart';
import '../shared/raqeeb_ui.dart';

/// Caregiver "Alerts" tab: every check-in of the last 30 days that created an alert for the care team.
///
/// Source: GET /api/Patients/{patientId}/checkins?days=30 (items with `alert != null`).
/// A caregiver cannot call GET /api/Alerts (staff only) – the check-in history carries the
/// alert severity and whether a doctor / nurse has acknowledged it.
/// Tap → the result screen of that check-in.
/// TODO(mobile team): switch to /api/notifications/me when the backend adds patient/caregiver notifications.
class CaregiverAlertsScreen extends StatelessWidget {
  final CaregiverDashboard? data;
  final Future<void> Function() onRefresh;

  const CaregiverAlertsScreen({super.key, required this.data, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final arabic = isArabic(context);
    final alerts = data?.alertCheckIns ?? const <CheckInResult>[];

    return Column(
      children: [
        RaqeebHeader(brand: l.cgBrand, title: l.alertsTitle),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.primaryPink,
            onRefresh: onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              children: [
                if (data == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(child: CircularProgressIndicator(color: AppColors.primaryPink)),
                  )
                else if (alerts.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Column(
                      children: [
                        const Icon(Icons.verified_rounded, size: 44, color: AppColors.stableGreen),
                        const SizedBox(height: 10),
                        Text(l.alertsEmpty, textAlign: TextAlign.center, style: AppStyles.jakartaRegularMuted16),
                      ],
                    ),
                  )
                else
                  for (final c in alerts) ...[
                    _AlertCard(
                      checkIn: c,
                      arabic: arabic,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckinResultScreen(
                            result: c,
                            flow: CheckinFlow(
                              onBehalf: true,
                              patientName: data!.patientFirstName,
                              relationship: data!.link?.relationship,
                            ),
                            fromHistory: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  final CheckInResult checkIn;
  final bool arabic;
  final VoidCallback onTap;

  const _AlertCard({required this.checkIn, required this.arabic, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final alert = checkIn.alert!;
    final status = alert.isUrgent ? CareStatus.red : CareStatus.orange;
    final names = checkIn.symptoms.map((s) => s.name(arabic)).join(arabic ? '، ' : ', ');

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: RCard(
        borderColor: alert.isAcknowledged ? null : status.color.withValues(alpha: 0.4),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: status.background,
              child: Icon(status.icon, color: status.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          alert.isUrgent ? l.alertUrgentLabel : l.alertHighLabel,
                          style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14.5, letterSpacing: 0, color: status.color),
                        ),
                      ),
                      Text(
                        shortDateTime(context, checkIn.submittedAt),
                        style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(names, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13)),
                  const SizedBox(height: 4),
                  // Who reported it: the patient, or a caregiver for the patient.
                  Row(
                    children: [
                      Icon(
                        isCaregiverCheckIn(checkIn) ? Icons.volunteer_activism_outlined : Icons.person_outline_rounded,
                        size: 15,
                        color: AppColors.tealAccent,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          submittedByText(l, checkIn),
                          style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        alert.isAcknowledged ? Icons.task_alt_rounded : Icons.hourglass_top_rounded,
                        size: 15,
                        color: alert.isAcknowledged ? AppColors.stableGreen : AppColors.attentionYellow,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          alert.isAcknowledged ? l.alertReviewed : l.alertWaiting,
                          style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.mutedText),
          ],
        ),
      ),
    );
  }
}
