import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Indeterminate "loading" bar: a pink segment of constant width slides
/// left <-> right inside the grey track (ease in-out, 2s each way, looping).
/// It never fills the track, it only changes position.
class AnalysisProgressBar extends StatefulWidget {
  const AnalysisProgressBar({super.key});

  static const double width = 190;
  static const double height = 5;

  /// Segment width as a fraction of the track.
  static const double _segmentFraction = 0.40;

  /// The segment's far edge stops here (fraction of the track), so it halts
  /// before reaching the end of the track.
  static const double _farEdgeFraction = 0.88;

  @override
  State<AnalysisProgressBar> createState() => _AnalysisProgressBarState();
}

class _AnalysisProgressBarState extends State<AnalysisProgressBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curve;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _curve = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const segmentWidth =
        AnalysisProgressBar.width * AnalysisProgressBar._segmentFraction;
    const maxStart = AnalysisProgressBar.width *
            AnalysisProgressBar._farEdgeFraction -
        segmentWidth;

    return SizedBox(
      width: AnalysisProgressBar.width,
      height: AnalysisProgressBar.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AnalysisProgressBar.height),
        child: DecoratedBox(
          decoration: const BoxDecoration(color: AppColors.trackGrey),
          child: AnimatedBuilder(
            animation: _curve,
            builder: (context, child) => Stack(
              children: [
                // `start` flips automatically in RTL layouts.
                PositionedDirectional(
                  start: maxStart * _curve.value,
                  top: 0,
                  bottom: 0,
                  width: segmentWidth,
                  child: child!,
                ),
              ],
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AnalysisProgressBar.height),
                gradient: const LinearGradient(
                  colors: [AppColors.primaryPink, AppColors.deepPink],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
