import 'package:flutter/material.dart';

class WelcomeBackgroundImage extends StatelessWidget {
  final String imagePath;
  final int current;
  final Duration transitionDuration;

  const WelcomeBackgroundImage(
      {super.key,
      required this.imagePath,
      required this.current,
      required this.transitionDuration});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: transitionDuration,
            switchInCurve: Curves.easeInOutCubic,
            switchOutCurve: Curves.easeInOutCubic,
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            layoutBuilder: (currentChild, previousChildren) {
              return Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              );
            },
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                const Color(0xFF1E3A8A).withOpacity(0.4),
                BlendMode.overlay,
              ),
              child: Image.asset(
                imagePath,
                key: ValueKey<int>(current),
                fit: BoxFit.cover,
                gaplessPlayback: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
