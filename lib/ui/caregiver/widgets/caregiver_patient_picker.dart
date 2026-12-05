import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';
import '../../../core/utils/date_text.dart';
import '../../../core/utils/relationship_text.dart';
import '../../../data/models/care_status.dart';
import '../../../data/models/caregiver_patient.dart';
import '../../../l10n/app_localizations.dart';
import '../../../services/caregiver_service.dart';
import '../../shared/raqeeb_ui.dart';

/// Opens the "My patients" sheet (GET /api/Caregivers/me/patients) and returns the chosen
/// patient id, or null when the sheet was closed / the current patient was tapped.
Future<String?> showCaregiverPatientPicker(BuildContext context, CaregiverDashboard data) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _PickerSheet(data: data),
  );
}

/// Bar above the patient card on the caregiver home (only when there are 2+ patients):
/// "You look after 3 patients · 1 needs attention   [Switch patient]".
class CaregiverPatientSwitcherBar extends StatelessWidget {
  final CaregiverDashboard data;
  final VoidCallback onTap;

  const CaregiverPatientSwitcherBar({super.key, required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final others = data.otherPatientsNeedingAttention;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.tealBg,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const Icon(Icons.groups_2_outlined, size: 20, color: AppColors.tealAccent),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.cgLookingAfter(data.patients.length),
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13, letterSpacing: 0),
                  ),
                  if (others > 0)
                    Text(
                      l.cgOthersNeedAttention(others),
                      style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0, color: AppColors.criticalRed),
                    ),
                ],
              ),
            ),
            if (others > 0) ...[
              const CircleAvatar(radius: 5, backgroundColor: AppColors.criticalRed),
              const SizedBox(width: 8),
            ],
            Text(
              l.cgSwitchPatient,
              style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 12.5, letterSpacing: 0, color: AppColors.tealAccent),
            ),
            const Icon(Icons.expand_more_rounded, color: AppColors.tealAccent),
          ],
        ),
      ),
    );
  }
}

class _PickerSheet extends StatelessWidget {
  final CaregiverDashboard data;

  const _PickerSheet({required this.data});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final currentId = data.profile.patient.id.toLowerCase();

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
      decoration: const BoxDecoration(
        color: AppColors.blushBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: AppColors.mutedText.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Text(l.cgMyPatientsTitle, style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 20)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(l.cgPickerSubtitle, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13)),
            ),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: data.patients.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final p = data.patients[i];
                  final isCurrent = p.patientId.toLowerCase() == currentId;
                  return CaregiverPatientTile(
                    patient: p,
                    selected: isCurrent,
                    onTap: () => Navigator.pop(context, isCurrent ? null : p.patientId),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One patient row (picker sheet and "Me" tab): initials + status dot, name, relationship,
/// primary badge, today's status and the number of active alerts.
class CaregiverPatientTile extends StatelessWidget {
  final CaregiverPatient patient;
  final bool selected;
  final VoidCallback? onTap;

  const CaregiverPatientTile({super.key, required this.patient, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = patient;
    final status = p.status;
    final rel = relationshipLabel(l, p.relationship);
    final last = p.lastCheckInAt == null ? l.cgNoCheckinYet : l.cgLastCheckin(shortDateTime(context, p.lastCheckInAt));

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: RCard(
        padding: const EdgeInsets.all(14),
        borderColor: selected ? AppColors.primaryPink : null,
        child: Row(
          children: [
            InitialsAvatar(initials: p.initials, radius: 22, statusDot: status.color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 15, letterSpacing: 0),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (rel != null) Pill(text: rel, color: AppColors.charcoal, background: AppColors.tealBg),
                      if (p.isPrimaryCaregiver)
                        Pill(
                          text: l.cgPrimaryCaregiver,
                          color: AppColors.charcoal,
                          background: AppColors.limeGreen,
                          icon: Icons.star_rounded,
                        ),
                      Pill(
                        text: status.shortLabel(l),
                        color: status.color,
                        background: status.background,
                      ),
                      if (p.activeAlertCount > 0)
                        Pill(
                          text: l.cgAlertsBadge(p.activeAlertCount),
                          color: AppColors.criticalRed,
                          background: AppColors.criticalRedBg,
                          icon: Icons.notifications_active_outlined,
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(last, style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0)),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              selected ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
              color: selected ? AppColors.primaryPink : AppColors.mutedText,
            ),
          ],
        ),
      ),
    );
  }
}
