import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';

class SplashAnimationWidget extends StatefulWidget {
  final Color backgroundOnBottom;
  final Color backgroundOnTop;
  final Color loadingColor;

  const SplashAnimationWidget({
    Key? key,
    this.backgroundOnBottom = const Color(0xFF003D9D),
    this.backgroundOnTop = const Color(0xFF001A70),
    this.loadingColor = Colors.white,
  }) : super(key: key);

  @override
  SplashAnimationWidgetState createState() => SplashAnimationWidgetState();
}

class SplashAnimationWidgetState extends State<SplashAnimationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _positionAnimation = Tween<Offset>(
      begin: const Offset(0.1, 0.0),
      end: const Offset(0.0, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return SlideTransition(
                position: _positionAnimation,
                child: Center(
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return LinearGradient(
                        colors: [
                          Tokens.colors.brandGreen.s500,
                          Tokens.colors.digitalBlue.s500,
                        ],
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.srcIn,
                    child: SvgPicture.asset(
                      Constants
                          .icCaveoLogoPath, // ignore: deprecated_member_use
                      // ignore: deprecated_member_use
                      color: Colors
                          .white, // necessário para permitir o shader funcionar corretamente
                    ),
                  ),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 60.0),
              child: CircularProgressIndicator(
                strokeWidth: 3.0,
                color: widget.loadingColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
