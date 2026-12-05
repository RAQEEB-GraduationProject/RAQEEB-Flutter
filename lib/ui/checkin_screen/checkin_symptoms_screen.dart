import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../core/utils/session_guard.dart';
import '../../data/models/symptom.dart';
import '../../data/models/symptom_definition.dart';
import '../../l10n/app_localizations.dart';
import '../../services/api_exception.dart';
import '../../services/checkin_service.dart';
import '../checkin_result_screen/checkin_result_screen.dart';
import 'checkin_questions_screen.dart';
import '../home_screen/widgets/evening_checkin_card.dart' show Mood;
import 'widgets/checkin_bottom_bar.dart';
import '../shared/raqeeb_ui.dart';
import 'checkin_flow.dart';
import 'widgets/feel_fine_card.dart';
import 'widgets/symptom_card.dart';
import 'widgets/symptom_category_chips.dart';
import 'widgets/symptom_search_field.dart';

class CheckinSymptomsScreen extends StatefulWidget {
  static const String route = '/checkin_symptoms';

  // The mood picked on the Home screen, carried through the check-in flow.
  final Mood? mood; // null if the patient didn't pick one

  /// Patient or caregiver ("on behalf") check-in. When null, a patient flow with [mood].
  final CheckinFlow? flow;

  const CheckinSymptomsScreen({super.key, this.mood, this.flow});

  @override
  State<CheckinSymptomsScreen> createState() => _CheckinSymptomsScreenState();
}

class _CheckinSymptomsScreenState extends State<CheckinSymptomsScreen> {
  final _service = CheckInService();

  CheckinFlow get _flow => widget.flow ?? CheckinFlow(mood: widget.mood);

  final Set<String> _selectedIds = {};
  bool _feelFine = false;
  String _query = '';
  SymptomCategory? _category; // null = All

  // Symptoms come from the backend: GET /api/Symptoms (names in EN + AR).
  SymptomLibrary? _library;
  List<Symptom> _symptoms = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSymptoms();
  }

  Future<void> _loadSymptoms({bool refresh = false}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final library = await _service.getSymptoms(refresh: refresh);
      if (!mounted) return;
      setState(() {
        _library = library;
        _symptoms = library.symptoms.map(Symptom.fromDefinition).toList();
        _loading = false;
      });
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
        _error = AppLocalizations.of(context)!.checkinSymptomsLoadError;
        _loading = false;
      });
    }
  }

  List<Symptom> _visibleSymptoms(AppLocalizations l) {
    final q = _query.trim().toLowerCase();
    return _symptoms.where((s) {
      final matchesCategory = _category == null || s.category == _category;
      final matchesQuery = q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.description.toLowerCase().contains(q) ||
          s.nameLocalized(l).toLowerCase().contains(q) ||
          s.descriptionLocalized(l).toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  bool get _canContinue => _feelFine || _selectedIds.isNotEmpty;

  String _summary(AppLocalizations l) {
    if (_feelFine) return l.checkinSummaryNoSymptoms;
    final n = _selectedIds.length;
    if (_flow.onBehalf) return l.cgSymptomsSelectedFor(n, _flow.patientName);
    if (n == 0) return l.checkinSummaryNoneSelected;
    return l.checkinSummarySelected(n);
  }

  void _toggleFeelFine() {
    setState(() {
      _feelFine = !_feelFine;
      if (_feelFine) _selectedIds.clear();
    });
  }

  void _toggleSymptom(Symptom symptom) {
    setState(() {
      _feelFine = false;
      if (!_selectedIds.remove(symptom.id)) _selectedIds.add(symptom.id);
    });
  }

  void _continue() {
    // "I feel fine": the backend needs at least one symptom, so nothing is sent.
    // TODO(mobile team): when the backend accepts a check-in with no symptoms,
    // send it here so the doctor also sees "no symptoms" days.
    // `result: true` is delivered to Home so the check-in is marked completed.
    if (_feelFine) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => CheckinResultScreen.feelFine(flow: _flow)),
        result: true,
      );
      return;
    }

    // Step 2: the follow-up questions of every selected symptom (from the API).
    final selected = _library!.symptoms.where((d) => _selectedIds.contains(d.code)).toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckinQuestionsScreen(symptoms: selected, flow: _flow),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final symptoms = _visibleSymptoms(l);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Design M-04: back arrow + "Symptom Check" + avatar.
            FlowAppBar(
              title: l.checkinHeaderTitle,
              onBack: () => Navigator.maybePop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _flow.onBehalf
                                    ? l.cgFeelingTitle(_flow.patientName)
                                    : l.checkinFeelingTitle,
                                style: AppStyles.jakartaBoldCharcoal32.copyWith(
                                  fontSize: 24,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _flow.onBehalf
                                    ? l.cgFeelingSubtitle(_flow.patientName)
                                    : l.checkinFeelingSubtitle,
                                style: AppStyles.jakartaRegularCharcoal16
                                    .copyWith(fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Material(
                          color: AppColors.tealBg,
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () {
                              // TODO: open symptom info / safety sheet.
                            },
                            child: const SizedBox(
                              width: 40,
                              height: 40,
                              child: Icon(
                                Icons.health_and_safety_outlined,
                                size: 22,
                                color: AppColors.tealAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FeelFineCard(
                      title: _flow.onBehalf ? l.cgFeelsFineTitle(_flow.patientName) : null,
                      selected: _feelFine,
                      onTap: _toggleFeelFine,
                    ),
                    const SizedBox(height: 14),
                    SymptomSearchField(
                      onChanged: (value) => setState(() => _query = value),
                    ),
                    const SizedBox(height: 12),
                    SymptomCategoryChips(
                      totalCount: _symptoms.length,
                      selected: _category,
                      onSelected: (c) => setState(() => _category = c),
                    ),
                    const SizedBox(height: 16),
                    if (_loading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Center(
                          child: CircularProgressIndicator(color: AppColors.primaryPink),
                        ),
                      )
                    else if (_error != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Column(
                            children: [
                              Text(
                                _error!,
                                textAlign: TextAlign.center,
                                style: AppStyles.jakartaRegularMuted16,
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton(
                                onPressed: () => _loadSymptoms(refresh: true),
                                child: Text(l.retryButton),
                              ),
                            ],
                          ),
                        ),
                      )
                    else if (symptoms.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Text(
                            l.symptomNoSymptomsFound,
                            style: AppStyles.jakartaRegularMuted16,
                          ),
                        ),
                      )
                    else
                      for (final symptom in symptoms) ...[
                        SymptomCard(
                          disabled: _feelFine,
                          symptom: symptom,
                          selected: _selectedIds.contains(symptom.id),
                          onTap: () => _toggleSymptom(symptom),
                        ),
                        const SizedBox(height: 12),
                      ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: CheckinBottomBar(
                summary: _summary(l),
                enabled: _canContinue && (_feelFine || _library != null),
                continueLabel: l.checkinContinueToQuestions,
                backLabel: l.checkinCancelReturnHome,
                onContinue: _continue,
                onBack: () => Navigator.maybePop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
