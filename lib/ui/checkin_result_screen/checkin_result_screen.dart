import 'package:flutter/material.dart';

import '../../core/app_contacts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/date_text.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/care_status.dart';
import '../../data/models/check_in.dart';
import '../../data/models/patient_profile.dart';
import '../../l10n/app_localizations.dart';
import '../../services/api_exception.dart';
import '../../services/patient_service.dart';
import '../../services/phone_service.dart';
import '../caregiver/widgets/caregiver_status_card.dart';
import '../checkin_screen/checkin_flow.dart';
import '../shared/raqeeb_ui.dart';
import '../sos_screens/sos_confirmation_screen.dart';

/// Step 4: result of the check-in, as graded by the backend (CTCAE rule engine).
///
/// Designs: "P-08 Risk Result" Green / Yellow / Orange (Vivid Pop) / Red for the patient,
/// "M-17 Caregiver Check-in Result" for the caregiver.
///
/// Colour = CareStatus from result.riskLevel (see care_status.dart):
///   None → Green · Low/Moderate → Yellow · High → Orange (care team alerted) · Urgent → Red (alerted)
///
/// Also opened from history / alerts with [fromHistory] = true (back simply closes it).
class CheckinResultScreen extends StatefulWidget {
  final CheckInResult? result;
  final bool feelFine;
  final CheckinFlow flow;
  final bool fromHistory;

  const CheckinResultScreen({
    super.key,
    required CheckInResult this.result,
    this.flow = const CheckinFlow(),
    this.fromHistory = false,
  }) : feelFine = false;

  /// "I feel fine" – nothing was sent (the backend needs at least one symptom).
  const CheckinResultScreen.feelFine({super.key, this.flow = const CheckinFlow()})
      : result = null,
        feelFine = true,
        fromHistory = false;

  @override
  State<CheckinResultScreen> createState() => _CheckinResultScreenState();
}

class _CheckinResultScreenState extends State<CheckinResultScreen> {
  PatientProfile? _profile; // care team names / phones + treatment context

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final p = await PatientService().getProfile();
      if (mounted) setState(() => _profile = p);
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } catch (_) {
      // Names / phones show "Not assigned".
    }
  }

  void _close() {
    if (widget.fromHistory) {
      Navigator.of(context).pop();
      return;
    }
    // Back to the home tab of the shell (patient or caregiver). Home re-reads the status.
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  /// Care-team phone: nurse first, then doctor (overview.careTeam).
  String? get _careTeamPhone => _profile?.nurse?.phoneNumber ?? _profile?.doctor?.phoneNumber;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final caregiver = widget.flow.onBehalf;
    final r = widget.result;
    final status = widget.feelFine ? CareStatus.green : CareStatusX.fromCheckIn(r);

    return PopScope(
      // A sent check-in: "back" goes Home, never to the questions again.
      canPop: widget.fromHistory,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        backgroundColor: AppColors.blushBackground,
        body: SafeArea(
          child: Column(
            children: [
              RaqeebHeader(
                brand: caregiver ? l.cgBrand : 'RAQEEB',
                title: caregiver
                    ? (_profile?.patient.displayName ?? widget.flow.patientName)
                    : (status == CareStatus.red ? l.resultHeaderEmergency : l.resultHeaderHome),
                bellAlert: status == CareStatus.red,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: caregiver ? _caregiverBody(l, status, r) : _patientBody(l, status, r),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- patient (P-08)

  Widget _patientBody(AppLocalizations l, CareStatus status, CheckInResult? r) {
    final arabic = isArabic(context);
    final chemo = _profile?.chemotherapy;
    final contextLine = [
      shortDateTime(context, r?.submittedAt ?? DateTime.now()),
      if (_profile?.protocolName != null) _profile!.protocolName!,
      if (chemo != null && chemo.totalCycles > 0)
        l.profileCycleTimelineValue(chemo.currentCycle, chemo.totalCycles, chemo.currentCycleDay),
      // A check-in the caregiver sent for the patient: "Reported by Sara (Daughter)".
      if (r != null && isCaregiverCheckIn(r)) submittedByText(l, r),
    ].join(' • ');

    final title = widget.feelFine
        ? l.resultFeelFineTitle
        : switch (status) {
            CareStatus.green => l.resultGreenTitle,
            CareStatus.yellow => l.resultYellowTitle,
            CareStatus.orange => l.resultOrangeTitle,
            _ => l.resultRedTitle,
          };
    final body = widget.feelFine
        ? l.resultFeelFineBody
        : switch (status) {
            CareStatus.green => l.resultGreenBody,
            CareStatus.yellow => l.resultYellowBody,
            CareStatus.orange => l.resultOrangeBody,
            _ => l.resultRedBody,
          };

    final careLead = _profile?.nurse ?? _profile?.doctor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pill(
          text: l.resultCheckinComplete,
          color: status.color,
          background: status.background,
          icon: Icons.check_rounded,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.schedule_rounded, size: 15, color: status.color),
            const SizedBox(width: 5),
            Expanded(
              child: Text(contextLine, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5)),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Status card.
        RCard(
          color: status.background,
          borderColor: status.color.withValues(alpha: 0.35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Pill(text: status.label(l), color: Colors.white, background: status.color, icon: status.icon),
                  const Spacer(),
                  Pill(
                    text: status.shortLabel(l),
                    color: status.color,
                    background: Colors.white.withValues(alpha: 0.7),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: AppStyles.jakartaBoldCharcoal32.copyWith(
                  fontSize: 21,
                  letterSpacing: -0.3,
                  color: status == CareStatus.red ? status.color : AppColors.charcoal,
                ),
              ),
              const SizedBox(height: 8),
              Text(body, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 14, height: 1.5)),
              if (r != null && r.symptoms.isNotEmpty) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                  child: Column(
                    children: [
                      for (var i = 0; i < r.symptoms.length; i++) ...[
                        _ClusterRow(index: i + 1, symptom: r.symptoms[i], arabic: arabic, accent: status.color),
                        if (i < r.symptoms.length - 1) const Divider(height: 14),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Divider(color: status.color.withValues(alpha: 0.25), height: 1),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.verified_user_outlined, size: 15, color: status.color),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l.resultCtcaeFooter,
                      style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12, color: status.color),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Care team status (alert sent / reviewed / logged).
        RCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InitialsAvatar(
                    initials: _initials(careLead?.displayName),
                    radius: 24,
                    statusDot: AppColors.stableGreen,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.resultCareTeamTitle.toUpperCase(),
                          style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 10.5, letterSpacing: 0.6, color: status.color),
                        ),
                        Text(
                          careLead?.displayName ?? l.notAssigned,
                          style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 17),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: status.background.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      r?.alert != null ? Icons.notifications_active_outlined : Icons.fact_check_outlined,
                      size: 17,
                      color: status.color,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        r?.alert == null
                            ? l.resultLoggedRecord
                            : (r!.alert!.isAcknowledged ? l.resultAlertSeen : l.resultAlertSent),
                        style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Green: next scheduled check-in (no schedule in the backend yet).
        if (status == CareStatus.green) ...[
          RCard(
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.stableGreenBg,
                  child: Icon(Icons.event_repeat_rounded, size: 20, color: AppColors.stableGreen),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.resultNextCheckinTitle, style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 16)),
                      // TODO(mobile team): no check-in schedule in the backend yet – show the
                      // next window here when it exists (e.g. "Tomorrow, 8:00 AM").
                      Text(l.notAssigned, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        _PlanCard(status: status),
        const SizedBox(height: 18),

        // Buttons.
        if (status == CareStatus.red) ...[
          PrimaryButton(
            text: l.callEmergency(AppContacts.emergencyNumber),
            icon: Icons.call_rounded,
            color: AppColors.criticalRed,
            onPressed: () => PhoneService.call(context, AppContacts.emergencyNumber),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            text: l.resultUseSos,
            icon: Icons.sos,
            color: AppColors.criticalRed,
            onPressed: () => Navigator.pushNamed(context, SosConfirmationScreen.route),
          ),
          const SizedBox(height: 10),
        ],
        if (status == CareStatus.orange) ...[
          PrimaryButton(
            text: l.callCareTeam,
            icon: Icons.call_rounded,
            color: const Color(0xFFB45309),
            onPressed: () => PhoneService.call(context, _careTeamPhone),
          ),
          const SizedBox(height: 10),
        ],
        PrimaryButton(
          text: l.resultBackHome,
          icon: Icons.arrow_back_rounded,
          onPressed: _close,
        ),
        if (status != CareStatus.green) ...[
          const SizedBox(height: 16),
          _SafetyNote(status: status, onCall: () => PhoneService.call(context, _careTeamPhone)),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------- caregiver (M-17 result)

  Widget _caregiverBody(AppLocalizations l, CareStatus status, CheckInResult? r) {
    final patient = _profile?.patient;
    final chemo = _profile?.chemotherapy;
    final name = patient?.displayName ?? widget.flow.patientName;
    final relationship = relationshipLabel(l, widget.flow.relationship);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Patient card.
        RCard(
          child: Row(
            children: [
              InitialsAvatar(initials: patient?.initials ?? '?', radius: 26, statusDot: status.color),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18)),
                    // Relationship of this caregiver to the patient (set by the admin).
                    if (relationship != null) ...[
                      const SizedBox(height: 2),
                      Pill(text: relationship, color: AppColors.charcoal, background: AppColors.tealBg),
                    ],
                    const SizedBox(height: 2),
                    Text(
                      chemo != null && chemo.totalCycles > 0
                          ? l.cgChemoCycle(chemo.currentCycle, chemo.currentCycleDay)
                          : l.notAssigned,
                      style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              Pill(text: status.shortLabel(l), color: status.color, background: status.background, icon: status.icon),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CaregiverStatusCard(
          status: status,
          patientName: widget.flow.patientName,
          checkIn: r,
          showBody: true,
        ),
        const SizedBox(height: 18),

        // Recommended actions (same plan steps as the patient, per colour).
        _PlanCard(status: status, caregiverTitle: true),
        const SizedBox(height: 18),

        // Direct dialers.
        Text(
          l.cgContactsTitle.toUpperCase(),
          style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11.5, letterSpacing: 0.6),
        ),
        const SizedBox(height: 10),
        DialerTile(
          icon: Icons.support_agent_rounded,
          title: _profile?.nurse?.displayName ?? _profile?.doctor?.displayName ?? l.notAssigned,
          subtitle: _careTeamPhone ?? l.notAssigned,
          onCall: () => PhoneService.call(context, _careTeamPhone),
        ),
        const SizedBox(height: 10),
        DialerTile(
          icon: Icons.phone_in_talk_rounded,
          title: l.cgCallName(widget.flow.patientName),
          subtitle: patient?.phoneNumber ?? l.notAssigned,
          onCall: () => PhoneService.call(context, patient?.phoneNumber),
        ),
        const SizedBox(height: 16),
        if (status == CareStatus.red) ...[
          PrimaryButton(
            text: l.callEmergency(AppContacts.emergencyNumber),
            icon: Icons.call_rounded,
            color: AppColors.criticalRed,
            onPressed: () => PhoneService.call(context, AppContacts.emergencyNumber),
          ),
          const SizedBox(height: 10),
        ],
        if (status == CareStatus.orange || status == CareStatus.red) ...[
          PrimaryButton(
            text: l.callCareTeam,
            icon: Icons.support_agent_rounded,
            color: AppColors.limeGreen,
            textColor: const Color(0xFF1F3B0A),
            onPressed: () => PhoneService.call(context, _careTeamPhone),
          ),
          const SizedBox(height: 10),
        ],
        SecondaryButton(
          text: l.cgBackHome,
          icon: Icons.arrow_back_rounded,
          onPressed: _close,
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

/// "SYMPTOM 1 — Nausea: Grade 2 • Moderate".
class _ClusterRow extends StatelessWidget {
  final int index;
  final CheckInSymptomResult symptom;
  final bool arabic;
  final Color accent;

  const _ClusterRow({required this.index, required this.symptom, required this.arabic, required this.accent});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = CareStatusX.fromRiskLevel(symptom.riskLevel);
    final grade = symptom.grade == null ? l.riskLevelNone : l.resultGradeLabel(symptom.grade!);

    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: s.background,
          child: Icon(symptom.isUrgent ? Icons.priority_high_rounded : Icons.healing_outlined, size: 18, color: s.color),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.resultSymptomCluster(index),
                style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 10.5, letterSpacing: 0.6, color: accent),
              ),
              Text(
                '${symptom.name(arabic)}: $grade • ${s.shortLabel(l)}',
                style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Wellness plan / self-care steps / care plan / emergency steps (3 steps per colour).
class _PlanCard extends StatelessWidget {
  final CareStatus status;
  final bool caregiverTitle;

  const _PlanCard({required this.status, this.caregiverTitle = false});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    final (String title, List<(String, String)> steps) = switch (status) {
      CareStatus.green => (l.planTitleGreen, [(l.planG1T, l.planG1B), (l.planG2T, l.planG2B), (l.planG3T, l.planG3B)]),
      CareStatus.yellow => (l.planTitleYellow, [(l.planY1T, l.planY1B), (l.planY2T, l.planY2B), (l.planY3T, l.planY3B)]),
      CareStatus.orange => (l.planTitleOrange, [(l.planO1T, l.planO1B), (l.planO2T, l.planO2B), (l.planO3T, l.planO3B)]),
      _ => (l.planTitleRed, [(l.planR1T, l.planR1B), (l.planR2T, l.planR2B), (l.planR3T, l.planR3B)]),
    };

    return RCard(
      child: Column(
        children: [
          CardTitle(
            icon: Icons.health_and_safety_outlined,
            iconColor: status.color,
            iconBackground: status.background,
            title: caregiverTitle ? l.cgActionsTitle : title,
            trailing: Pill(text: l.stepsCount(steps.length), color: status.color, background: status.background),
          ),
          const SizedBox(height: 14),
          NumberedSteps(steps: steps, numberColor: status.color),
        ],
      ),
    );
  }
}

class _SafetyNote extends StatelessWidget {
  final CareStatus status;
  final VoidCallback onCall;

  const _SafetyNote({required this.status, required this.onCall});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final red = status == CareStatus.red || status == CareStatus.orange;
    final color = red ? AppColors.criticalRed : AppColors.attentionYellow;
    final bg = red ? AppColors.criticalRedBg : AppColors.attentionYellowBg;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.safetyNoteTitle.toUpperCase(),
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11.5, letterSpacing: 0.5, color: color),
                ),
                const SizedBox(height: 4),
                Text(l.safetyNoteBody, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4)),
                const SizedBox(height: 6),
                InkWell(
                  onTap: onCall,
                  child: Text(
                    l.callCareTeam,
                    style: AppStyles.jakartaBoldCharcoal14.copyWith(
                      fontSize: 12.5,
                      letterSpacing: 0,
                      color: color,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
