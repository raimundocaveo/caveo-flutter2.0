import 'package:flutter/material.dart';

class WelcomePageIndicators extends StatelessWidget {
  final int itemCount;
  final int currentIndex;
  final int progressVersion;
  final Duration progressDuration;
  final VoidCallback onProgressComplete;
  final void Function(int index) onIndicatorTap;
  final double height;
  final double spacing;
  final double activeOpacity;
  final double inactiveOpacity;

  const WelcomePageIndicators({
    super.key,
    required this.itemCount,
    required this.currentIndex,
    required this.progressVersion,
    required this.progressDuration,
    required this.onProgressComplete,
    required this.onIndicatorTap,
    this.height = 2.0,
    this.spacing = 8.0,
    this.activeOpacity = 0.9,
    this.inactiveOpacity = 0.3,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - (itemCount - 1) * spacing) / itemCount;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(itemCount, (index) {
            final isActive = currentIndex == index;
            final isPast = index < currentIndex;

            return GestureDetector(
              onTap: () => onIndicatorTap(index),
              child: Container(
                width: itemWidth,
                height: height,
                margin: EdgeInsets.only(
                  right: index < itemCount - 1 ? spacing : 0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(inactiveOpacity),
                  borderRadius: BorderRadius.circular(height),
                ),
                child: isActive
                    ? TweenAnimationBuilder<double>(
                        key: ValueKey<int>(progressVersion),
                        duration: progressDuration,
                        tween: Tween(begin: 0.0, end: 1.0),
                        curve: Curves.linear,
                        onEnd: onProgressComplete,
                        builder: (context, value, child) {
                          return FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(activeOpacity),
                                borderRadius: BorderRadius.circular(height),
                              ),
                            ),
                          );
                        },
                      )
                    : isPast
                        ? Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(activeOpacity),
                              borderRadius: BorderRadius.circular(height),
                            ),
                          )
                        : null,
              ),
            );
          }),
        );
      },
    );
  }
}
