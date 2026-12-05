import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';
import '../../../l10n/app_localizations.dart';
import 'select_indicator.dart';

class FeelFineCard extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;

  /// Custom title, e.g. "Fatima feels fine" in the caregiver check-in. Defaults to l.feelFineTitle.
  final String? title;

  const FeelFineCard({super.key, required this.selected, required this.onTap, this.title});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    // Selected = lime card with a dark check (design M-04 "I Feel Fine State").
    return Material(
      color: selected ? AppColors.limeGreen : AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.limeGreen : AppColors.trackGrey,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected ? AppColors.surface : AppColors.tealBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.sentiment_satisfied_alt_rounded,
                  size: 24,
                  color: AppColors.charcoal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title ?? l.feelFineTitle,
                      style: AppStyles.jakartaBoldCharcoal14.copyWith(
                        fontSize: 15,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.feelFineSubtitle,
                      style: AppStyles.jakartaRegularCharcoal16.copyWith(
                        fontSize: 12,
                        color: AppColors.charcoal.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              selected
                  ? Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: AppColors.charcoal,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_rounded, size: 18, color: AppColors.surface),
                    )
                  : const SelectIndicator(selected: false),
            ],
          ),
        ),
      ),
    );
  }
}
