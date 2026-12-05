import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../l10n/app_localizations.dart';
import '../../main.dart' show MyApp;
import '../../services/auth_service.dart';
import '../../services/caregiver_service.dart';
import '../settings_screen/logout_dialog.dart';
import '../shared/raqeeb_ui.dart';
import 'widgets/caregiver_patient_picker.dart';

/// Caregiver "Me" tab: account (from login), the patient being viewed (relationship, primary),
/// every patient this caregiver looks after (tap = switch), language, log out.
class CaregiverMeScreen extends StatefulWidget {
  final CaregiverDashboard? data;

  /// Switch to another patient (handled by the shell → Home reloads every tab).
  final ValueChanged<String> onSwitchPatient;

  const CaregiverMeScreen({super.key, required this.data, required this.onSwitchPatient});

  @override
  State<CaregiverMeScreen> createState() => _CaregiverMeScreenState();
}

class _CaregiverMeScreenState extends State<CaregiverMeScreen> {
  String? _name;
  String? _hospital;

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final auth = AuthService();
    final name = await auth.fullName;
    final hospital = await auth.hospitalName;
    if (mounted) {
      setState(() {
        _name = name;
        _hospital = hospital;
      });
    }
  }

  Future<void> _logout() async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const LogoutDialog(),
    );
    if (confirmed == true && mounted) {
      await AuthService().logout();
      if (mounted) goToLogin(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final arabic = isArabic(context);
    final data = widget.data;
    final patient = data?.profile.patient;
    final link = data?.link;
    final relationship = relationshipLabel(l, link?.relationship);
    final patients = data?.patients ?? const [];

    return Column(
      children: [
        RaqeebHeader(brand: l.cgBrand, title: l.meTitle),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            children: [
              RCard(
                child: Row(
                  children: [
                    InitialsAvatar(initials: _initials(_name), radius: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_name ?? l.notAssigned, style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18)),
                          const SizedBox(height: 4),
                          Pill(text: l.meRoleCaregiver, color: AppColors.charcoal, background: AppColors.limeGreen),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              RCard(
                child: Column(
                  children: [
                    _Row(icon: Icons.local_hospital_outlined, label: l.meHospital, value: _hospital ?? l.notAssigned),
                    const Divider(height: 22),
                    _Row(icon: Icons.favorite_border_rounded, label: l.mePatient, value: patient?.displayName ?? l.notAssigned),
                    const Divider(height: 22),
                    _Row(
                      icon: Icons.badge_outlined,
                      label: l.profileMrn,
                      value: patient?.medicalRecordNumber ?? l.notAssigned,
                    ),
                    const Divider(height: 22),
                    _Row(
                      icon: Icons.family_restroom_rounded,
                      label: l.cgRelationshipLabel,
                      value: relationship ?? l.notAssigned,
                    ),
                    const Divider(height: 22),
                    _Row(
                      icon: Icons.star_outline_rounded,
                      label: l.cgPrimaryCaregiver,
                      value: (link?.isPrimaryCaregiver ?? false) ? l.yesLabel : l.noLabel,
                    ),
                  ],
                ),
              ),
              // Every patient of this caregiver – tap another one to switch.
              if (patients.length > 1) ...[
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                  child: Text(
                    l.cgMyPatientsCount(patients.length).toUpperCase(),
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11.5, letterSpacing: 0.6),
                  ),
                ),
                for (final p in patients) ...[
                  CaregiverPatientTile(
                    patient: p,
                    selected: p.patientId.toLowerCase() == (patient?.id ?? '').toLowerCase(),
                    onTap: p.patientId.toLowerCase() == (patient?.id ?? '').toLowerCase()
                        ? null
                        : () => widget.onSwitchPatient(p.patientId),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
              const SizedBox(height: 14),
              RCard(
                child: Row(
                  children: [
                    const Icon(Icons.language_rounded, color: AppColors.tealAccent),
                    const SizedBox(width: 12),
                    Expanded(child: Text(l.meLanguage, style: AppStyles.jakartaBoldCharcoal14.copyWith(letterSpacing: 0))),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'ar', label: Text('العربية')),
                        ButtonSegment(value: 'en', label: Text('English')),
                      ],
                      selected: {arabic ? 'ar' : 'en'},
                      showSelectedIcon: false,
                      onSelectionChanged: (s) => MyApp.setLocale(context, Locale(s.first)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SecondaryButton(
                text: l.settingsLogOut,
                icon: Icons.logout_rounded,
                color: AppColors.criticalRed,
                onPressed: _logout,
              ),
            ],
          ),
        ),
      ],
    );
  }

  static String _initials(String? name) {
    if (name == null || name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    final first = parts.first.substring(0, 1);
    final last = parts.length > 1 ? parts.last.substring(0, 1) : '';
    return (first + last).toUpperCase();
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Row({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.tealAccent),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13))),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13, letterSpacing: 0),
          ),
        ),
      ],
    );
  }
}
