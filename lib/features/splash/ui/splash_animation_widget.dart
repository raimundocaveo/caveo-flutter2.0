import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.835,
          colors: [
            widget.backgroundOnTop,
            widget.backgroundOnBottom,
          ],
          stops: const [0.5, 1.0],
        ),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return SlideTransition(
                position: _positionAnimation,
                child: Center(
                  child: SvgPicture.asset(
                    Constants.icCaveoLogoPath,
                    colorFilter: const ColorFilter.mode(
                        Color(0xFF65E07C), BlendMode.srcIn),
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
