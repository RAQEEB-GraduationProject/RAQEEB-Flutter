import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../l10n/app_localizations.dart';
import '../../services/caregiver_service.dart';
import '../shared/raqeeb_ui.dart';

/// Caregiver "Meds" tab: the patient's active medications (read-only).
///
/// Source: GET /api/Patients/{patientId}/treatments (status = Active).
/// TODO(mobile team): dose times, reminders and "taken / skipped" need a medication-schedule
/// API in the backend (not available yet).
class CaregiverMedsScreen extends StatelessWidget {
  final CaregiverDashboard? data;
  final Future<void> Function() onRefresh;

  const CaregiverMedsScreen({super.key, required this.data, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final meds = data?.profile.activeTreatments ?? const [];

    return Column(
      children: [
        RaqeebHeader(brand: l.cgBrand, title: l.medsTitle),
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
                else if (meds.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Text(l.medsEmpty, textAlign: TextAlign.center, style: AppStyles.jakartaRegularMuted16),
                  )
                else ...[
                  for (final m in meds) ...[
                    RCard(
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.limeGreen,
                            child: Icon(Icons.medication_rounded, color: AppColors.charcoal),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.medicationName,
                                  style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 16.5),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  [m.dose, m.route, m.frequency]
                                      .whereType<String>()
                                      .where((s) => s.isNotEmpty)
                                      .join(' • '),
                                  style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
                if (data != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, size: 16, color: AppColors.mutedText),
                      const SizedBox(width: 6),
                      Expanded(child: Text(l.medsManagedNote, style: AppStyles.jakartaMediumMuted12)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
