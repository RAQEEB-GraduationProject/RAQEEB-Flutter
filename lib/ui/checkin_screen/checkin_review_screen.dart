import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/relationship_text.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/patient_profile.dart';
import '../../data/models/symptom.dart';
import '../../data/models/symptom_definition.dart';
import '../../l10n/app_localizations.dart';
import '../../services/api_exception.dart';
import '../../services/auth_service.dart';
import '../../services/checkin_service.dart';
import '../../services/patient_service.dart';
import '../checkin_result_screen/checkin_result_screen.dart';
import '../home_screen/widgets/evening_checkin_card.dart' show MoodX;
import '../shared/raqeeb_ui.dart';
import 'checkin_flow.dart';
import 'widgets/checkin_progress_header.dart';

/// Step 3: Final Review & Submit (designs "P-07 Review & Submit" and "Caregiver Step 5 Final Review").
///
/// The designs' "Vitals Summary" card is replaced by a "Check-in Summary"
/// (symptoms, answers, mood, time) – RAQEEB check-ins have no vital signs.
///
/// Data shown:
///   - selected symptoms + chosen answers (from the questions screen, labels from GET /api/Symptoms)
///   - care team names + treatment context (PatientService: overview, chemotherapy, treatments)
///   - caregiver: patient card (name, MRN, age) + caregiver name (login) + authorization checkbox
///
/// "Submit" → POST /api/Patients/{patientId}/checkins → result screen (step 4).
/// While sending, the button shows "Sending..." (design P-07 Sending State).
class CheckinReviewScreen extends StatefulWidget {
  final List<SymptomDefinition> symptoms;
  final Map<String, Map<String, Object>> answers; // code → (questionId → value)
  final CheckinFlow flow;

  const CheckinReviewScreen({
    super.key,
    required this.symptoms,
    required this.answers,
    this.flow = const CheckinFlow(),
  });

  @override
  State<CheckinReviewScreen> createState() => _CheckinReviewScreenState();
}

class _CheckinReviewScreenState extends State<CheckinReviewScreen> {
  final _checkIns = CheckInService();

  PatientProfile? _profile;
  String? _caregiverName;
  bool _consent = false; // caregiver authorization checkbox
  bool _sending = false;

  // Shown in the summary ("Time").
  final DateTime _openedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadContext();
  }

  // Care team + treatment context. Optional: the review still works without it.
  Future<void> _loadContext() async {
    try {
      final profile = await PatientService().getProfile();
      final name = widget.flow.onBehalf ? await AuthService().fullName : null;
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _caregiverName = name;
      });
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } catch (_) {
      // Keep "Not assigned" texts.
    }
  }

  Future<void> _submit() async {
    final l = AppLocalizations.of(context)!;

    if (widget.flow.onBehalf && !_consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.cgConsentRequired), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    setState(() => _sending = true);

    try {
      final result = await _checkIns.submit(widget.answers);
      if (!mounted) return;
      // Replace the review with the result (back from the result goes Home).
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => CheckinResultScreen(result: result, flow: widget.flow)),
      );
    } on UnauthorizedException {
      if (mounted) goToLogin(context);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      // Caregiver whose link to this patient was removed by the admin in the meantime:
      // the backend answers 404. Go back Home – it reloads "My patients" and moves on.
      if (widget.flow.onBehalf && e.statusCode == 404) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.cgNoLongerAssigned), behavior: SnackBarBehavior.floating),
        );
        Navigator.of(context).popUntil((route) => route.isFirst);
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), behavior: SnackBarBehavior.floating),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.resultSendError), behavior: SnackBarBehavior.floating),
      );
    }
  }

  /// "Caregiver: Sara (Daughter)" – the check-in is saved on the patient, reported by this caregiver.
  String _caregiverLine(AppLocalizations l) {
    final name = _caregiverName ?? l.notAssigned;
    final rel = relationshipLabel(l, widget.flow.relationship);
    return rel == null ? l.cgCaregiverLabel(name) : l.cgCaregiverLabelRel(name, rel);
  }

  int get _answerCount => widget.answers.values.fold(0, (sum, m) => sum + m.length);

  int get _questionCount => widget.symptoms.fold(0, (sum, s) => sum + s.questions.length);

  /// The chosen labels of the first two questions, e.g. "Moderate • 1 to 2 days".
  String _answerSummary(SymptomDefinition s, bool arabic) {
    final chosen = <String>[];
    for (final q in s.questions) {
      final value = widget.answers[s.code]?[q.id];
      if (value == null) continue;
      if (q.isNumber) {
        final unit = q.unit(arabic);
        chosen.add(unit == null ? '$value' : '$value $unit');
      } else {
        for (final o in q.options) {
          if (o.value == value) chosen.add(o.label(arabic));
        }
      }
      if (chosen.length == 2) break;
    }
    return chosen.join(' • ');
  }

  String _teamText(AppLocalizations l) {
    final names = [_profile?.doctor?.displayName, _profile?.nurse?.displayName]
        .whereType<String>()
        .where((n) => n.isNotEmpty)
        .toList();
    if (names.isEmpty) return l.reviewCareTeamFallback;
    return names.join(' ${l.reviewAnd} ');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final arabic = isArabic(context);
    final flow = widget.flow;
    final profile = _profile;
    final patient = profile?.patient;
    final chemo = profile?.chemotherapy;
    final time = TimeOfDay.fromDateTime(_openedAt).format(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            if (flow.onBehalf) FlowAppBar(title: l.reviewStepTitle, onBack: () => Navigator.maybePop(context)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (flow.onBehalf)
                      _Banner(
                        icon: Icons.family_restroom_rounded,
                        title: l.cgReportingFor(flow.patientName),
                        subtitle: l.cgReportingForSubtitle,
                      )
                    else
                      CheckinProgressHeader(
                        step: 3,
                        totalSteps: CheckinFlow.totalSteps,
                        title: l.reviewStepTitle,
                      ),
                    const SizedBox(height: 18),
                    Text(
                      flow.onBehalf ? l.cgReviewHeadline(flow.patientName) : l.reviewHeadline,
                      style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 26, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      flow.onBehalf ? l.cgReviewSubtitle(flow.patientName) : l.reviewSubtitle,
                      style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 14, height: 1.45),
                    ),
                    const SizedBox(height: 16),

                    // Caregiver: who is being reported for.
                    if (flow.onBehalf) ...[
                      RCard(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                InitialsAvatar(initials: patient?.initials ?? '?', radius: 24),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        patient?.displayName ?? flow.patientName,
                                        style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18),
                                      ),
                                      Text(
                                        [
                                          l.patientMrnShort(patient?.medicalRecordNumber ?? l.notAssigned),
                                          if (patient?.age != null) l.patientAgeShort(patient!.age!),
                                        ].join(' • '),
                                        style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                                      ),
                                    ],
                                  ),
                                ),
                                Pill(text: l.activePatient, color: AppColors.charcoal, background: AppColors.tealBg),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.tealBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.volunteer_activism_outlined, size: 16, color: AppColors.tealAccent),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _caregiverLine(l),
                                      style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                                    ),
                                  ),
                                  Text(
                                    l.cgAuthorized,
                                    style: AppStyles.jakartaBoldStableGreen12.copyWith(letterSpacing: 0),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Where the check-in goes (care team names from the overview).
                    flow.onBehalf
                        ? RCard(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CircleAvatar(
                                  radius: 18,
                                  backgroundColor: AppColors.limeGreen,
                                  child: Icon(Icons.verified_user_rounded, size: 19, color: AppColors.charcoal),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              l.careTeamRoutingTitle,
                                              style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14, letterSpacing: 0),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Pill(text: l.liveChip, color: AppColors.charcoal, background: AppColors.limeGreen),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        l.reviewAfterSubmitBody(_teamText(l)),
                                        style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(22)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CircleAvatar(
                                  radius: 18,
                                  backgroundColor: AppColors.surface,
                                  child: Icon(Icons.shield_rounded, size: 19, color: AppColors.tealAccent),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l.reviewAfterSubmitTitle,
                                        style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14, letterSpacing: 0),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        l.reviewAfterSubmitBody(_teamText(l)),
                                        style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                    const SizedBox(height: 14),

                    // Check-in Summary (replaces the designs' Vitals Summary).
                    RCard(
                      child: Column(
                        children: [
                          CardTitle(icon: Icons.fact_check_outlined, title: l.reviewSummaryTitle),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: StatTile(
                                  label: l.reviewSummarySymptoms,
                                  value: '${widget.symptoms.length}',
                                  icon: Icons.healing_outlined,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: StatTile(
                                  label: l.reviewSummaryAnswers,
                                  value: '$_answerCount/$_questionCount',
                                  icon: Icons.checklist_rounded,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: StatTile(
                                  label: l.reviewSummaryMood,
                                  value: flow.mood == null
                                      ? l.reviewSummaryNoMood
                                      : '${flow.mood!.emoji} ${flow.mood!.labelLocalized(l)}',
                                  icon: Icons.mood_rounded,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: StatTile(
                                  label: l.reviewSummaryTime,
                                  value: time,
                                  icon: Icons.schedule_rounded,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Reported symptoms with the chosen answers.
                    RCard(
                      child: Column(
                        children: [
                          CardTitle(
                            icon: Icons.healing_rounded,
                            iconColor: AppColors.charcoal,
                            iconBackground: AppColors.limeGreen,
                            title: l.reviewReportedSymptoms,
                            trailing: TextButton.icon(
                              onPressed: _sending ? null : () => Navigator.maybePop(context),
                              icon: const Icon(Icons.edit_outlined, size: 16, color: AppColors.tealAccent),
                              label: Text(
                                l.reviewEdit,
                                style: AppStyles.jakartaBoldCharcoal14.copyWith(
                                  fontSize: 13,
                                  letterSpacing: 0,
                                  color: AppColors.tealAccent,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          for (final s in widget.symptoms) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.tealBg.withValues(alpha: 0.7),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 17,
                                    backgroundColor: AppColors.surface,
                                    child: Icon(iconForSymptomCode(s.code), size: 18, color: AppColors.tealAccent),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s.name(arabic),
                                          style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14.5, letterSpacing: 0),
                                        ),
                                        Text(
                                          _answerSummary(s, arabic),
                                          style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Treatment context: protocol + regimen + cycle (chemotherapy / treatments APIs).
                    RCard(
                      child: Column(
                        children: [
                          CardTitle(
                            icon: Icons.medication_outlined,
                            iconColor: AppColors.violetAccent,
                            iconBackground: AppColors.softLavender,
                            title: l.reviewTreatmentContext,
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.tealBg.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        profile?.protocolName ?? l.notAssigned,
                                        style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 15, letterSpacing: 0),
                                      ),
                                      Text(
                                        profile?.regimen ?? l.notAssigned,
                                        style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5),
                                      ),
                                    ],
                                  ),
                                ),
                                if (chemo != null && chemo.totalCycles > 0)
                                  Pill(
                                    text: l.profileCycleTimelineValue(
                                        chemo.currentCycle, chemo.totalCycles, chemo.currentCycleDay),
                                    icon: Icons.calendar_today_rounded,
                                    color: AppColors.charcoal,
                                    background: flow.onBehalf ? AppColors.limeGreen : AppColors.tealBg,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Caregiver authorization.
                    if (flow.onBehalf) ...[
                      const SizedBox(height: 14),
                      InkWell(
                        onTap: _sending ? null : () => setState(() => _consent = !_consent),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: _consent,
                              activeColor: AppColors.tealAccent,
                              onChanged: _sending ? null : (v) => setState(() => _consent = v ?? false),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Text(
                                  l.cgConsent(flow.patientName),
                                  style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
              color: AppColors.surface,
              child: Column(
                children: [
                  PrimaryButton(
                    text: _sending
                        ? l.reviewSending
                        : (flow.onBehalf ? l.cgReviewSubmit(flow.patientName) : l.reviewSubmit),
                    icon: Icons.check_circle_rounded,
                    loading: _sending,
                    onPressed: (flow.onBehalf && !_consent) ? null : _submit,
                  ),
                  TextButton.icon(
                    onPressed: _sending ? null : () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_rounded, size: 16, color: AppColors.charcoal),
                    label: Text(
                      l.reviewBackToQuestions,
                      style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13, letterSpacing: 0),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _Banner({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundColor: AppColors.surface, child: Icon(icon, size: 19, color: AppColors.tealAccent)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14, letterSpacing: 0, color: AppColors.tealAccent)),
                Text(subtitle, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.verified_user_outlined, size: 18, color: AppColors.tealAccent),
        ],
      ),
    );
  }
}
