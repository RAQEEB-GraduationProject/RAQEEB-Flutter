import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';
import 'analysis_spinner.dart';

enum AnalysisStepState { completed, inProgress, upcoming }

class AnalysisStepData {
  final String title;
  final String subtitle;
  final String statusLabel;
  final AnalysisStepState state;

  const AnalysisStepData({
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.state,
  });
}

/// White rounded card listing the analysis steps with connectors between them.
class AnalysisStepsCard extends StatelessWidget {
  final List<AnalysisStepData> steps;

  const AnalysisStepsCard({super.key, required this.steps});

  static const double _iconSize = 40;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 18, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepPink.withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            _StepRow(step: steps[i]),
            if (i != steps.length - 1) const _Connector(),
          ],
        ],
      ),
    );
  }
}

class _Connector extends StatelessWidget {
  const _Connector();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AnalysisStepsCard._iconSize / 2 - 1,
        top: 8,
        bottom: 8,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Container(
          width: 2,
          height: 22,
          decoration: BoxDecoration(
            color: AppColors.trackGrey,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final AnalysisStepData step;

  const _StepRow({required this.step});

  @override
  Widget build(BuildContext context) {
    final upcoming = step.state == AnalysisStepState.upcoming;
    final titleColor =
        upcoming ? AppColors.disabledText : AppColors.charcoal;
    final subtitleColor =
        upcoming ? AppColors.disabledText : AppColors.mutedText;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepIcon(state: step.state),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        step.title,
                        style: AppStyles.jakartaBoldCharcoal14.copyWith(
                          fontSize: 15,
                          letterSpacing: 0,
                          color: titleColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _StatusChip(label: step.statusLabel, state: step.state),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                step.subtitle,
                style: AppStyles.jakartaRegularCharcoal16.copyWith(
                  fontSize: 12.5,
                  height: 1.4,
                  color: subtitleColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepIcon extends StatelessWidget {
  final AnalysisStepState state;

  const _StepIcon({required this.state});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Widget child) = switch (state) {
      AnalysisStepState.completed => (
          AppColors.limeGreen,
          const Icon(Icons.check_rounded,
              size: 22, color: AppColors.stableGreen),
        ),
      AnalysisStepState.inProgress => (
          AppColors.powderPink,
          const AnalysisSpinner(size: 20),
        ),
      AnalysisStepState.upcoming => (
          AppColors.trackGrey,
          const Icon(Icons.schedule_rounded,
              size: 20, color: AppColors.disabledText),
        ),
    };

    return Container(
      width: AnalysisStepsCard._iconSize,
      height: AnalysisStepsCard._iconSize,
      decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final AnalysisStepState state;

  const _StatusChip({required this.label, required this.state});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (state) {
      AnalysisStepState.completed => (
          AppColors.limeGreen,
          AppColors.stableGreen
        ),
      AnalysisStepState.inProgress => (
          AppColors.powderPink,
          AppColors.deepPink
        ),
      AnalysisStepState.upcoming => (
          AppColors.trackGrey,
          AppColors.disabledText
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (state == AnalysisStepState.inProgress) ...[
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.deepPink,
              ),
            ),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: AppStyles.jakartaBoldCharcoal14.copyWith(
              fontSize: 11,
              letterSpacing: 0.2,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
