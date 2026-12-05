import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/symptom.dart';
import '../../data/models/symptom_definition.dart';
import '../../l10n/app_localizations.dart';
import '../shared/raqeeb_ui.dart';
import 'checkin_flow.dart';
import 'checkin_review_screen.dart';
import 'widgets/checkin_progress_header.dart';

/// Step 2 of the check-in: the follow-up questions of every selected symptom
/// (designs "M-05 Follow-up Questions" for the patient and "Caregiver Check-in Step 3").
///
/// Questions, options and number limits come from GET /api/Symptoms – nothing is hard-coded.
/// One symptom per page. "Continue" is enabled only when every question of the current
/// symptom is answered (the backend rejects incomplete check-ins).
/// The last "Continue" opens the Final Review (step 3), which sends the check-in.
class CheckinQuestionsScreen extends StatefulWidget {
  final List<SymptomDefinition> symptoms;
  final CheckinFlow flow;

  const CheckinQuestionsScreen({super.key, required this.symptoms, this.flow = const CheckinFlow()});

  @override
  State<CheckinQuestionsScreen> createState() => _CheckinQuestionsScreenState();
}

class _CheckinQuestionsScreenState extends State<CheckinQuestionsScreen> {
  int _index = 0; // current symptom

  // symptom code → (question id → value). Values: option "value" or an int.
  final Map<String, Map<String, Object>> _answers = {};

  // One text controller per number question (keeps what was typed when paging).
  final Map<String, TextEditingController> _numberControllers = {};

  final _scroll = ScrollController();

  SymptomDefinition get _current => widget.symptoms[_index];

  bool get _isLast => _index == widget.symptoms.length - 1;

  @override
  void dispose() {
    for (final c in _numberControllers.values) {
      c.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  bool _isComplete(SymptomDefinition s) =>
      s.questions.every((q) => _answers[s.code]?.containsKey(q.id) ?? false);

  void _setAnswer(SymptomQuestion q, Object? value) {
    setState(() {
      final map = _answers.putIfAbsent(_current.code, () => {});
      if (value == null) {
        map.remove(q.id);
      } else {
        map[q.id] = value;
      }
    });
  }

  void _next() {
    if (!_isLast) {
      setState(() => _index++);
      if (_scroll.hasClients) _scroll.jumpTo(0);
      return;
    }

    // Step 3: Final Review (sends the check-in).
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckinReviewScreen(
          symptoms: widget.symptoms,
          answers: {
            for (final s in widget.symptoms) s.code: Map<String, Object>.from(_answers[s.code] ?? {}),
          },
          flow: widget.flow,
        ),
      ),
    );
  }

  void _back() {
    if (_index > 0) {
      setState(() => _index--);
      if (_scroll.hasClients) _scroll.jumpTo(0);
    } else {
      Navigator.maybePop(context); // back to the symptom list (step 1)
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final arabic = isArabic(context);
    final flow = widget.flow;
    final symptom = _current;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            if (flow.onBehalf) FlowAppBar(title: l.questionsTitle, onBack: _back),
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (flow.onBehalf)
                      _OnBehalfBanner(
                        title: l.cgOnBehalfTitle(flow.patientName),
                        subtitle: l.cgOnBehalfSubtitle,
                      )
                    else
                      CheckinProgressHeader(
                        step: 2,
                        totalSteps: CheckinFlow.totalSteps,
                        title: l.questionsTitle,
                      ),
                    const SizedBox(height: 16),

                    // "SYMPTOM 1 OF 2 TRACKED / Nausea"
                    RCard(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.tealBg,
                            child: Icon(iconForSymptomCode(symptom.code), color: AppColors.tealAccent),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l.questionsSymptomTracked(_index + 1, widget.symptoms.length),
                                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                                    fontSize: 10.5,
                                    letterSpacing: 0.6,
                                    color: AppColors.tealAccent,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  symptom.name(arabic),
                                  style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    for (var i = 0; i < symptom.questions.length; i++) ...[
                      _QuestionCard(
                        index: i,
                        total: symptom.questions.length,
                        question: symptom.questions[i],
                        arabic: arabic,
                        value: _answers[symptom.code]?[symptom.questions[i].id],
                        controller: symptom.questions[i].isNumber
                            ? _numberControllers.putIfAbsent(
                                '${symptom.code}/${symptom.questions[i].id}',
                                () => TextEditingController(
                                  text: '${_answers[symptom.code]?[symptom.questions[i].id] ?? ''}',
                                ),
                              )
                            : null,
                        onChanged: (v) => _setAnswer(symptom.questions[i], v),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Tip card (lime for the patient, lavender note for the caregiver).
                    _TipCard(
                      title: flow.onBehalf ? l.cgTipTitle : l.questionsTipTitle,
                      body: flow.onBehalf ? l.cgTipBody(flow.patientName) : l.questionsTipBody,
                      caregiver: flow.onBehalf,
                    ),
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
                    text: _isLast ? l.questionsContinueToReview : l.questionsContinue,
                    icon: Icons.arrow_forward_rounded,
                    onPressed: _isComplete(symptom) ? _next : null,
                  ),
                  TextButton(
                    onPressed: _back,
                    child: Text(
                      _index > 0 ? l.questionsPreviousStep : l.checkinCancelReturnHome,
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

class _OnBehalfBanner extends StatelessWidget {
  final String title;
  final String subtitle;

  const _OnBehalfBanner({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.surface,
            child: Icon(Icons.record_voice_over_outlined, color: AppColors.tealAccent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13.5, letterSpacing: 0)),
                Text(subtitle, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.shield_outlined, size: 18, color: AppColors.mutedText),
        ],
      ),
    );
  }
}

/// One question: chip "Q1 OF 5" + text + answers.
/// 2 options → two big side-by-side tiles; more options → numbered rows; number → text field.
class _QuestionCard extends StatelessWidget {
  final int index;
  final int total;
  final SymptomQuestion question;
  final bool arabic;
  final Object? value;
  final TextEditingController? controller;
  final ValueChanged<Object?> onChanged;

  const _QuestionCard({
    required this.index,
    required this.total,
    required this.question,
    required this.arabic,
    required this.value,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final options = question.options;

    return RCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pill(
            text: l.questionChip(index + 1, total),
            color: AppColors.charcoal,
            background: index.isEven ? AppColors.tealBg : AppColors.limeGreen,
          ),
          const SizedBox(height: 12),
          Text(
            question.text(arabic),
            style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 18, height: 1.3, letterSpacing: -0.2),
          ),
          const SizedBox(height: 14),
          if (question.isNumber)
            _NumberAnswer(question: question, arabic: arabic, controller: controller!, onChanged: onChanged)
          else if (options.length == 2)
            Row(
              children: [
                for (var i = 0; i < 2; i++) ...[
                  Expanded(
                    child: _BigOption(
                      label: options[i].label(arabic),
                      icon: i == 0 ? Icons.check_circle_outline_rounded : Icons.do_not_disturb_on_outlined,
                      selected: value == options[i].value,
                      onTap: () => onChanged(value == options[i].value ? null : options[i].value),
                    ),
                  ),
                  if (i == 0) const SizedBox(width: 10),
                ],
              ],
            )
          else
            for (var i = 0; i < options.length; i++) ...[
              _NumberedOption(
                number: i + 1,
                label: options[i].label(arabic),
                selected: value == options[i].value,
                onTap: () => onChanged(value == options[i].value ? null : options[i].value),
              ),
              if (i < options.length - 1) const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

class _BigOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _BigOption({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.tealBg : AppColors.background,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: 104,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: selected ? AppColors.tealAccent : AppColors.trackGrey),
          ),
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: _Check(selected: selected),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 26, color: selected ? AppColors.tealAccent : AppColors.charcoal),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.jakartaBoldCharcoal14.copyWith(
                        fontSize: 13,
                        letterSpacing: 0,
                        color: selected ? AppColors.tealAccent : AppColors.charcoal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NumberedOption extends StatelessWidget {
  final int number;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NumberedOption({required this.number, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.tealBg.withValues(alpha: selected ? 0.9 : 0.55),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: selected ? AppColors.primaryPink : AppColors.tealBg,
                child: Text(
                  '$number',
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                    fontSize: 15,
                    letterSpacing: 0,
                    color: selected ? AppColors.surface : AppColors.charcoal,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                    fontSize: 14,
                    letterSpacing: 0,
                    color: selected ? AppColors.tealAccent : AppColors.charcoal,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _Check(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _Check extends StatelessWidget {
  final bool selected;

  const _Check({required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: selected ? AppColors.primaryPink : AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: selected ? AppColors.primaryPink : AppColors.mutedText, width: 1.4),
      ),
      child: selected ? const Icon(Icons.check_rounded, size: 15, color: AppColors.surface) : null,
    );
  }
}

class _NumberAnswer extends StatelessWidget {
  final SymptomQuestion question;
  final bool arabic;
  final TextEditingController controller;
  final ValueChanged<Object?> onChanged;

  const _NumberAnswer({
    required this.question,
    required this.arabic,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final min = question.min ?? 0;
    final max = question.max ?? 999;
    final number = int.tryParse(controller.text.trim());
    final invalid = controller.text.trim().isNotEmpty && (number == null || number < min || number > max);

    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 20),
      decoration: InputDecoration(
        hintText: l.checkinNumberHint(min, max),
        suffixText: question.unit(arabic),
        errorText: invalid ? l.checkinNumberInvalid(min, max) : null,
        filled: true,
        fillColor: AppColors.tealBg.withValues(alpha: 0.6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
      ),
      onChanged: (text) {
        final n = int.tryParse(text.trim());
        // Only a whole number inside min..max counts as an answer.
        onChanged(n != null && n >= min && n <= max ? n : null);
      },
    );
  }
}

class _TipCard extends StatelessWidget {
  final String title;
  final String body;
  final bool caregiver;

  const _TipCard({required this.title, required this.body, required this.caregiver});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: caregiver ? AppColors.tealBg : AppColors.limeGreen.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: caregiver ? AppColors.softLavender : AppColors.limeGreen,
            child: Icon(Icons.lightbulb_outline_rounded,
                size: 19, color: caregiver ? AppColors.violetAccent : AppColors.charcoal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13.5, letterSpacing: 0)),
                const SizedBox(height: 3),
                Text(body, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
