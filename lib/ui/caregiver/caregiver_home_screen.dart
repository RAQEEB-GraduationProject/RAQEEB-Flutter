import 'package:flutter/material.dart';

import '../../core/app_contacts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/care_status.dart';
import '../../l10n/app_localizations.dart';
import '../../services/api_exception.dart';
import '../../services/caregiver_service.dart';
import '../../services/phone_service.dart';
import '../checkin_result_screen/checkin_result_screen.dart';
import '../checkin_screen/checkin_flow.dart';
import '../checkin_screen/checkin_symptoms_screen.dart';
import '../shared/raqeeb_ui.dart';
import '../sos_screens/sos_confirmation_screen.dart';
import 'widgets/caregiver_patient_picker.dart';
import 'widgets/caregiver_status_card.dart';

/// Caregiver home (designs "M-17 Caregiver Home": Green Stable / Missing Check-in / Red Critical,
/// plus Yellow / Orange from the caregiver result designs).
///
/// Real data from CaregiverService (patient overview, chemotherapy, treatments, check-ins).
/// Buttons:
///   Enter today's check-in on behalf → check-in flow with CheckinFlow(onBehalf: true)
///   View check-in / Open alert details → result screen of today's check-in
///   Call buttons → phone numbers from the overview (patient / nurse / doctor), emergency number
///   Active alerts tile → Alerts tab · Current medication tile → Meds tab · Bell → Alerts tab
///   SOS → the existing SOS screen (no SOS endpoint in the backend yet)
///   Switch patient (2+ patients) → "My patients" sheet (GET /api/Caregivers/me/patients)
class CaregiverHomeScreen extends StatefulWidget {
  final VoidCallback onOpenAlerts;
  final VoidCallback onOpenMeds;

  /// Called after the data changed (e.g. a new check-in), so the other tabs reload.
  final ValueChanged<CaregiverDashboard?> onDataLoaded;

  const CaregiverHomeScreen({
    super.key,
    required this.onOpenAlerts,
    required this.onOpenMeds,
    required this.onDataLoaded,
  });

  @override
  State<CaregiverHomeScreen> createState() => CaregiverHomeScreenState();
}

/// Public so the shell can ask Home to switch patient (from the "Me" tab).
class CaregiverHomeScreenState extends State<CaregiverHomeScreen> {
  final _service = CaregiverService();

  CaregiverDashboard? _data;
  bool _loading = true;
  bool _noPatient = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool refresh = false}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await _service.load(refresh: refresh);
      if (!mounted) return;
      setState(() {
        _data = data;
        _noPatient = data == null;
        _loading = false;
      });
      widget.onDataLoaded(data);
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = AppLocalizations.of(context)!.loadError;
        _loading = false;
      });
    }
  }

  /// Switch to another patient of this caregiver, then reload every tab.
  Future<void> switchPatient(String patientId) async {
    await _service.switchTo(patientId);
    if (mounted) await _load(refresh: true);
  }

  Future<void> _pickPatient() async {
    final d = _data;
    if (d == null) return;
    final id = await showCaregiverPatientPicker(context, d);
    if (id != null && mounted) await switchPatient(id);
  }

  CheckinFlow _flow(CaregiverDashboard d) => CheckinFlow(
        onBehalf: true,
        patientName: d.patientFirstName,
        relationship: d.link?.relationship,
      );

  Future<void> _startCheckin() async {
    final d = _data;
    if (d == null) return;
    await Navigator.pushNamed(
      context,
      CheckinSymptomsScreen.route,
      arguments: _flow(d),
    );
    if (mounted) _load(refresh: true);
  }

  Future<void> _openToday() async {
    final d = _data;
    final today = d?.today;
    if (d == null || today == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckinResultScreen(
          result: today,
          flow: _flow(d),
          fromHistory: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final d = _data;

    return Column(
      children: [
        RaqeebHeader(
          brand: l.cgBrand,
          title: d?.profile.patient.displayName ?? l.cgBrand,
          bellAlert: (d?.activeAlerts.isNotEmpty ?? false),
          onBellTap: widget.onOpenAlerts,
        ),
        Expanded(child: _body(l, d)),
      ],
    );
  }

  Widget _body(AppLocalizations l, CaregiverDashboard? d) {
    if (_loading && d == null) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primaryPink));
    }
    if (_error != null && d == null) {
      return _Message(text: _error!, button: l.retryButton, onPressed: () => _load(refresh: true));
    }
    if (_noPatient || d == null) {
      return _Message(text: l.profileNoPatientLinked, button: l.retryButton, onPressed: () => _load(refresh: true));
    }

    final p = d.profile;
    final patient = p.patient;
    final status = d.status;
    final chemo = p.chemotherapy;
    final first = d.patientFirstName;
    final careLead = p.nurse ?? p.doctor;
    final careLeadPhone = p.nurse?.phoneNumber ?? p.doctor?.phoneNumber;
    final meds = p.activeTreatments;
    final relationship = relationshipLabel(l, d.link?.relationship);

    // Main action per status (designs).
    final (String actionLabel, VoidCallback action) = switch (status) {
      CareStatus.missing || CareStatus.green => (l.cgEnterOnBehalf, _startCheckin),
      CareStatus.yellow => (l.cgViewDetails, _openToday),
      _ => (l.cgOpenAlert, _openToday),
    };

    return RefreshIndicator(
      color: AppColors.primaryPink,
      onRefresh: () => _load(refresh: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Several patients → switcher (patients needing attention are marked).
            if (d.hasSeveralPatients) ...[
              CaregiverPatientSwitcherBar(data: d, onTap: _pickPatient),
              const SizedBox(height: 12),
            ],

            // Patient card.
            RCard(
              child: Row(
                children: [
                  InitialsAvatar(initials: patient.initials, radius: 28, statusDot: status.color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                patient.displayName,
                                overflow: TextOverflow.ellipsis,
                                style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18),
                              ),
                            ),
                            // Relationship of this caregiver to the patient (set by the admin).
                            if (relationship != null) ...[
                              const SizedBox(width: 6),
                              Pill(text: relationship, color: AppColors.charcoal, background: AppColors.tealBg),
                            ],
                          ],
                        ),
                        if (d.link?.isPrimaryCaregiver ?? false) ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, size: 14, color: AppColors.attentionYellow),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  l.cgYouArePrimary,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppStyles.jakartaMediumMuted12.copyWith(letterSpacing: 0),
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 3),
                        Text(
                          chemo != null && chemo.totalCycles > 0
                              ? l.cgChemoCycle(chemo.currentCycle, chemo.currentCycleDay)
                              : l.notAssigned,
                          style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Pill(
                    text: status.shortLabel(l),
                    color: status.color,
                    background: status.background,
                    icon: status == CareStatus.green ? null : status.icon,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            CaregiverStatusCard(
              status: status,
              patientName: first,
              checkIn: d.today,
              lastCheckInAt: d.lastCheckInAt,
              actionLabel: actionLabel,
              onAction: action,
              secondaryLabel: status == CareStatus.missing ? l.cgCallName(first) : null,
              onSecondary: status == CareStatus.missing ? () => PhoneService.call(context, patient.phoneNumber) : null,
            ),

            // A new check-in is always possible (e.g. symptoms changed later in the day).
            if (status != CareStatus.missing && status != CareStatus.green) ...[
              const SizedBox(height: 10),
              SecondaryButton(text: l.cgEnterOnBehalf, icon: Icons.edit_note_rounded, onPressed: _startCheckin),
            ],
            const SizedBox(height: 20),

            // One-touch contacts.
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.cgContactsTitle.toUpperCase(),
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11.5, letterSpacing: 0.6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (status == CareStatus.red) ...[
              DialerTile(
                icon: Icons.local_hospital_rounded,
                title: l.callEmergency(AppContacts.emergencyNumber),
                subtitle: AppContacts.emergencyNumber,
                accent: AppColors.criticalRed,
                onCall: () => PhoneService.call(context, AppContacts.emergencyNumber),
              ),
              const SizedBox(height: 10),
            ],
            DialerTile(
              icon: Icons.support_agent_rounded,
              title: careLead?.displayName ?? l.notAssigned,
              subtitle: careLeadPhone ?? l.notAssigned,
              badge: careLead?.role,
              onCall: () => PhoneService.call(context, careLeadPhone),
            ),
            const SizedBox(height: 10),
            DialerTile(
              icon: Icons.phone_in_talk_rounded,
              title: l.cgCallName(first),
              subtitle: patient.phoneNumber ?? l.notAssigned,
              onCall: () => PhoneService.call(context, patient.phoneNumber),
            ),
            const SizedBox(height: 16),

            // Active alerts + current medication.
            Row(
              children: [
                Expanded(
                  child: _InfoTile(
                    icon: Icons.notifications_active_outlined,
                    iconBg: d.activeAlerts.isEmpty ? AppColors.limeGreen : AppColors.criticalRedBg,
                    iconColor: d.activeAlerts.isEmpty ? AppColors.charcoal : AppColors.criticalRed,
                    dot: d.activeAlerts.isNotEmpty,
                    title: l.cgActiveAlerts(d.activeAlerts.length),
                    subtitle: d.activeAlerts.isEmpty ? l.cgNoActiveAlerts : l.cgActiveAlertsSub,
                    subtitleColor: d.activeAlerts.isEmpty ? AppColors.stableGreen : AppColors.criticalRed,
                    onTap: widget.onOpenAlerts,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _InfoTile(
                    icon: Icons.medication_outlined,
                    iconBg: AppColors.limeGreen,
                    iconColor: AppColors.charcoal,
                    title: l.cgCurrentMeds,
                    // TODO(mobile team): no dose schedule (times) in the backend yet – shows the
                    // first active medication from /treatments.
                    subtitle: meds.isEmpty ? l.notAssigned : meds.first.summary,
                    onTap: widget.onOpenMeds,
                  ),
                ),
              ],
            ),

            if (status == CareStatus.missing || status == CareStatus.red) ...[
              const SizedBox(height: 16),
              PrimaryButton(
                text: l.cgSos,
                icon: Icons.sos,
                color: AppColors.criticalRed,
                // TODO(mobile team): connect to POST /api/sos when the backend adds it.
                onPressed: () => Navigator.pushNamed(context, SosConfirmationScreen.route),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final bool dot;
  final String title;
  final String subtitle;
  final Color? subtitleColor;
  final VoidCallback onTap;

  const _InfoTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.dot = false,
    this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: RCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 17, backgroundColor: iconBg, child: Icon(icon, size: 18, color: iconColor)),
                const Spacer(),
                if (dot) const CircleAvatar(radius: 5, backgroundColor: AppColors.criticalRed),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 18, letterSpacing: -0.3),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.jakartaRegularCharcoal16.copyWith(
                fontSize: 11.5,
                color: subtitleColor ?? AppColors.charcoal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  final String button;
  final VoidCallback onPressed;

  const _Message({required this.text, required this.button, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 40, color: AppColors.mutedText),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 14)),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.primaryPink),
              onPressed: onPressed,
              child: Text(button),
            ),
          ],
        ),
      ),
    );
  }
}
