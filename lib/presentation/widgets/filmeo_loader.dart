import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// A custom loading indicator that animates between three states:
/// State 1: Three separate small rectangles
/// State 2: One larger rectangle and one small rectangle
/// State 3: One full-width rectangle
///
/// The animation creates a visual effect of rectangles merging and expanding
class FilmeoLoader extends HookWidget {
  const FilmeoLoader({
    super.key,
    this.duration = const Duration(milliseconds: 600),
  });

  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    // Animation controller for cycling through the three states
    final animationController = useAnimationController(
      duration: duration,
    );

    // Repeat the animation infinitely with direction changes
    useEffect(() {
      animationController.repeat(reverse: true);
      return null;
    }, [animationController]);

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        // Apply easeInOutCubic curve for more natural and snappy animation
        final curvedProgress = Curves.easeInOutCubic.transform(animationController.value);

        // Calculate the expanding pill width (6.0 to 30.0)
        final expandingPillWidth = 6.0 + (24.0 * curvedProgress);

        return SizedBox(
          width: 30,
          height: 3,
          child: Stack(
            children: [
              // Underlying pill 1 (left) - black30
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 6,
                  height: 3,
                  decoration: BoxDecoration(
                    color: theme.black30,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ),

              // Underlying pill 2 (middle) - tertiary
              Positioned(
                left: 12,
                top: 0,
                child: Container(
                  width: 6,
                  height: 3,
                  decoration: BoxDecoration(
                    color: theme.tertiary,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ),

              // Underlying pill 3 (right) - tertiary
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 6,
                  height: 3,
                  decoration: BoxDecoration(
                    color: theme.tertiary,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ),

              // Top expanding pill - black30
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: expandingPillWidth,
                  height: 3,
                  decoration: BoxDecoration(
                    color: theme.black30,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
