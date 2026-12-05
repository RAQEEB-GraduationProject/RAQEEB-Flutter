import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';
import '../../../l10n/app_localizations.dart';

/// Caregiver bottom navigation (design M-17): Home · Alerts · Meds · Me.
/// Same look as the patient HomeBottomNav.
class CaregiverBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool alertDot; // red dot on "Alerts" when there are unreviewed alerts

  const CaregiverBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.alertDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final items = [
      (icon: Icons.home_rounded, label: l.navHome),
      (icon: Icons.notifications_active_outlined, label: l.navAlerts),
      (icon: Icons.medical_information_outlined, label: l.navMeds),
      (icon: Icons.person_outline_rounded, label: l.navMe),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppColors.charcoal.withValues(alpha: 0.1),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < items.length; i++)
            _NavItem(
              icon: items[i].icon,
              label: items[i].label,
              selected: i == currentIndex,
              dot: i == 1 && alertDot,
              onTap: () => onTap(i),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final bool dot;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.dot,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = selected ? AppColors.surface : AppColors.charcoal;

    return Material(
      color: selected ? AppColors.softPink : Colors.transparent,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          width: 76,
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(icon, size: 22, color: color),
                  if (dot)
                    const Positioned(
                      right: -2,
                      top: -2,
                      child: CircleAvatar(radius: 4, backgroundColor: AppColors.criticalRed),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: AppStyles.jakartaBoldCharcoal14.copyWith(
                  fontSize: 11.5,
                  letterSpacing: 0,
                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
