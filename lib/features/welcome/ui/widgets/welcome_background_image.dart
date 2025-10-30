import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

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
      child: Container(
        color: Tokens.colors.darkBackground.s500,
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
                Tokens.colors.brand.s700.withOpacity(0.4),
                BlendMode.overlay,
              ),
              child: CachedNetworkImage(
                imageUrl: imagePath,
                key: ValueKey<int>(current),
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => const Center(
                  child: Icon(Icons.error, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
