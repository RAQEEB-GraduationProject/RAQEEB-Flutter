import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';

/// Small building blocks shared by the new check-in and caregiver screens,
/// so every screen looks like the designs (rounded white cards, pill chips,
/// numbered steps, one-touch dialers).

/// Top bar of the result / caregiver screens: logo + small brand label + title + bell + avatar.
/// The logo is the app's own asset (assets/images/raqeeb_ribbon.png).
class RaqeebHeader extends StatelessWidget {
  final String brand;
  final String title;
  final VoidCallback? onBellTap;
  final bool bellAlert; // red bell / dot when there is something urgent
  final VoidCallback? onAvatarTap;

  const RaqeebHeader({
    super.key,
    required this.brand,
    required this.title,
    this.onBellTap,
    this.bellAlert = false,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(color: AppColors.charcoal.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          const AppLogoBadge(),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  brand,
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                    fontSize: 10.5,
                    letterSpacing: 0.8,
                    color: AppColors.primaryPink,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 18),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onBellTap,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  Icons.notifications_none_rounded,
                  color: bellAlert ? AppColors.criticalRed : AppColors.charcoal,
                ),
                if (bellAlert)
                  const Positioned(
                    right: 1,
                    top: 1,
                    child: CircleAvatar(radius: 4, backgroundColor: AppColors.criticalRed),
                  ),
              ],
            ),
          ),
          if (onAvatarTap != null)
            InkWell(
              customBorder: const CircleBorder(),
              onTap: onAvatarTap,
              child: const CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.primaryPink,
                child: Icon(Icons.person_outline_rounded, size: 19, color: AppColors.surface),
              ),
            ),
        ],
      ),
    );
  }
}

/// The app logo (ribbon) in a small rounded tile – used instead of the "R" square of the designs.
class AppLogoBadge extends StatelessWidget {
  final double size;

  const AppLogoBadge({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.powderPink.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Image.asset(
        'assets/images/raqeeb_ribbon.png',
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const Icon(Icons.favorite, color: AppColors.primaryPink),
      ),
    );
  }
}

/// Back arrow + title + pink avatar (Symptom Check / Follow-up Questions / Final Review).
class FlowAppBar extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const FlowAppBar({super.key, required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.charcoal),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              title,
              style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 19),
            ),
          ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.primaryPink,
            child: Icon(Icons.person_outline_rounded, size: 19, color: AppColors.surface),
          ),
        ],
      ),
    );
  }
}

/// White rounded card with a soft shadow.
class RCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color? borderColor;

  const RCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = AppColors.surface,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: borderColor == null ? null : Border.all(color: borderColor!, width: 1.4),
        boxShadow: [
          BoxShadow(color: AppColors.charcoal.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: child,
    );
  }
}

/// Rounded pill / chip.
class Pill extends StatelessWidget {
  final String text;
  final Color color; // text colour
  final Color background;
  final IconData? icon;

  const Pill({super.key, required this.text, required this.color, required this.background, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 11, letterSpacing: 0.2, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Card title row: round icon + title + optional trailing widget.
class CardTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color iconColor;
  final Color iconBackground;
  final Widget? trailing;

  const CardTitle({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor = AppColors.tealAccent,
    this.iconBackground = AppColors.tealBg,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(color: iconBackground, shape: BoxShape.circle),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(title, style: AppStyles.jakartaSemiBoldCharcoal20.copyWith(fontSize: 17)),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// "1  Title / body" numbered steps inside a card (wellness plan, recommended actions).
class NumberedSteps extends StatelessWidget {
  final List<(String, String)> steps; // (title, body)
  final Color numberColor;

  const NumberedSteps({super.key, required this.steps, required this.numberColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.trackGrey),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundColor: numberColor,
                  child: Text(
                    '${i + 1}',
                    style: AppStyles.jakartaBoldSurface14.copyWith(fontSize: 12, letterSpacing: 0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(steps[i].$1, style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 13.5, letterSpacing: 0)),
                      const SizedBox(height: 3),
                      Text(steps[i].$2, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (i < steps.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}

/// One-touch dialer row: round icon + name + phone + green call button.
class DialerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle; // phone number or "Not assigned"
  final String? badge;
  final VoidCallback onCall;
  final Color accent;

  const DialerTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onCall,
    this.badge,
    this.accent = const Color(0xFF3F6212),
  });

  @override
  Widget build(BuildContext context) {
    return RCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: AppColors.limeGreen,
            child: Icon(icon, color: accent, size: 22),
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
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14.5, letterSpacing: 0),
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(width: 6),
                      Pill(text: badge!, color: AppColors.charcoal, background: AppColors.tealBg),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: AppStyles.jakartaRegularCharcoal16.copyWith(fontSize: 12.5)),
              ],
            ),
          ),
          Material(
            color: accent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onCall,
              child: const SizedBox(
                width: 42,
                height: 42,
                child: Icon(Icons.call_rounded, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Big pink (or custom colour) full-width button, with an optional loading state.
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;
  final Color textColor;
  final bool loading;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.color = AppColors.primaryPink,
    this.textColor = Colors.white,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          disabledBackgroundColor: color.withValues(alpha: 0.55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
        onPressed: loading ? null : onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
              )
            else if (icon != null)
              Icon(icon, size: 20, color: textColor),
            if (loading || icon != null) const SizedBox(width: 10),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppStyles.jakartaBoldSurface14.copyWith(fontSize: 15, letterSpacing: 0, color: textColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White outlined full-width button.
class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color color;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.color = AppColors.charcoal,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surface,
          side: BorderSide(color: color.withValues(alpha: 0.35)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 19, color: color),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppStyles.jakartaBoldCharcoal14.copyWith(fontSize: 14.5, letterSpacing: 0, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small stat tile (label + big value), used in summaries.
class StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color background;
  final Color foreground;

  const StatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.background = AppColors.tealBg,
    this.foreground = AppColors.charcoal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppStyles.jakartaBoldCharcoal14.copyWith(
                    fontSize: 11,
                    letterSpacing: 0.2,
                    color: foreground.withValues(alpha: 0.8),
                  ),
                ),
              ),
              Icon(icon, size: 16, color: foreground.withValues(alpha: 0.8)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: 19, letterSpacing: -0.2, color: foreground),
          ),
        ],
      ),
    );
  }
}

/// Initials avatar (no patient photos in the backend yet).
class InitialsAvatar extends StatelessWidget {
  final String initials;
  final double radius;
  final Color? statusDot;

  const InitialsAvatar({super.key, required this.initials, this.radius = 26, this.statusDot});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.softLavender,
          child: Text(
            initials,
            style: AppStyles.jakartaBoldCharcoal32.copyWith(fontSize: radius * 0.7, color: AppColors.violetAccent),
          ),
        ),
        if (statusDot != null)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: radius * 0.5,
              height: radius * 0.5,
              decoration: BoxDecoration(
                color: statusDot,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
