import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../data/models/check_in.dart';
import '../../l10n/app_localizations.dart';
import '../checkin_result_screen/checkin_result_screen.dart';
import 'widgets/analysis_progress_bar.dart';
import 'widgets/analysis_steps_card.dart';
import 'widgets/heart_animation.dart';

/// Step 3: shown while the check-in is sent and graded by the backend.
///
/// [submit] sends POST /api/Patients/{patientId}/checkins (CheckInService.submit).
/// - Success → replaced by the result screen (step 4) with the graded result.
/// - Failure → pops with the error, so the questions screen can show it and keep the answers.
/// The screen stays at least [_minimumTime] so the animation is not just a flash.
/// Without [submit] (old named route) it only shows the animation, as before.
class CheckinAnalysisScreen extends StatefulWidget {
  static const String route = '/checkin_analysis';

  final Future<CheckInResult> Function()? submit;

  const CheckinAnalysisScreen({super.key, this.submit});

  @override
  State<CheckinAnalysisScreen> createState() => _CheckinAnalysisScreenState();
}

class _CheckinAnalysisScreenState extends State<CheckinAnalysisScreen> {
  static const _minimumTime = Duration(milliseconds: 1800);

  @override
  void initState() {
    super.initState();
    if (widget.submit != null) _run();
  }

  Future<void> _run() async {
    try {
      final results = await Future.wait<Object>([
        widget.submit!(),
        Future<Object>.delayed(_minimumTime, () => true),
      ]);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => CheckinResultScreen(result: results[0] as CheckInResult),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context, e); // the questions screen shows the error
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    final steps = [
      AnalysisStepData(
        title: l.analysisStepSubmittedTitle,
        subtitle: l.analysisStepSubmittedSubtitle,
        statusLabel: l.analysisStatusCompleted,
        state: AnalysisStepState.completed,
      ),
      AnalysisStepData(
        title: l.analysisStepAnalyzingTitle,
        subtitle: l.analysisStepAnalyzingSubtitle,
        statusLabel: l.analysisStatusInProgress,
        state: AnalysisStepState.inProgress,
      ),
      AnalysisStepData(
        title: l.analysisStepPreparingTitle,
        subtitle: l.analysisStepPreparingSubtitle,
        statusLabel: l.analysisStatusUpcoming,
        state: AnalysisStepState.upcoming,
      ),
    ];

    return PopScope(
      // Do not leave while the check-in is being sent.
      canPop: widget.submit == null,
      child: Scaffold(
      backgroundColor: AppColors.blushBackground,
      body: SafeArea(
        child: Column(
          children: [
            _Header(brand: l.analysisBrand, title: l.analysisTitle),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                child: Column(
                  children: [
                    const HeartAnimation(),
                    const SizedBox(height: 22),
                    Text(
                      l.analysisHeadline,
                      textAlign: TextAlign.center,
                      style: AppStyles.jakartaBoldCharcoal32.copyWith(
                        fontSize: 24,
                        letterSpacing: -0.5,
                        color: AppColors.charcoal,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        l.analysisSubtitle,
                        textAlign: TextAlign.center,
                        style: AppStyles.jakartaRegularCharcoal16.copyWith(
                          fontSize: 15,
                          height: 1.6,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const AnalysisProgressBar(),
                    const SizedBox(height: 28),
                    AnalysisStepsCard(steps: steps),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 1),
                          child: Icon(
                            Icons.lock_outline_rounded,
                            size: 18,
                            color: AppColors.violetAccent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            l.analysisSecureNote,
                            textAlign: TextAlign.center,
                            style: AppStyles.jakartaRegularCharcoal16.copyWith(
                              fontSize: 12.5,
                              height: 1.45,
                              color: AppColors.charcoal.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l.analysisPleaseWait,
                      textAlign: TextAlign.center,
                      style: AppStyles.jakartaRegularCharcoal16.copyWith(
                        fontSize: 12.5,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

class _Header extends StatelessWidget {
  final String brand;
  final String title;

  const _Header({required this.brand, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.blushBackground,
        boxShadow: [
          BoxShadow(
            color: AppColors.deepPink.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            brand,
            style: AppStyles.jakartaBoldCharcoal14.copyWith(
              fontSize: 11,
              letterSpacing: 1.2,
              color: AppColors.deepPink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppStyles.jakartaBoldCharcoal14.copyWith(
              fontSize: 20,
              letterSpacing: -0.3,
              color: AppColors.charcoal,
            ),
          ),
        ],
      ),
    );
  }
}
