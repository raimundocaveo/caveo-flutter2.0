import 'dart:math' as math show sqrt;

import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/application_colors.dart';
import '../models/stage_registration.dart';

class AnimatedIndicator extends StatefulWidget {
  final double? size;
  final Color color;
  final StageState state;

  const AnimatedIndicator({
    super.key,
    this.size,
    this.color = ApplicationColors.green,
    this.state = StageState.notCompleted,
  });

  @override
  State<AnimatedIndicator> createState() => _AnimatedIndicatorState();
}

class _AnimatedIndicatorState extends State<AnimatedIndicator> with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    if (widget.state == StageState.working) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget? get _icon {
    if (widget.state != StageState.concluded) return null;

    return const Icon(
      Icons.check,
      size: 12,
      color: ApplicationColors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CirclePainter(
        _controller,
        state: widget.state,
        color: _indicatorColor,
      ),
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: Center(child: _icon),
      ),
    );
  }

  Color get _indicatorColor {
    return widget.state == StageState.notCompleted ? AppColors.lightGrey04 : widget.color;
  }
}

class _CirclePainter extends CustomPainter {
  final Color color;
  final StageState state;
  final Animation<double> _animation;

  _CirclePainter(
    this._animation, {
    required this.state,
    required this.color,
  }) : super(repaint: _animation);

  void circle(Canvas canvas, Rect rect, double value) {
    final opacity = (1.0 - (value / 4.0));
    var colorIcon = color.withOpacity(0.2);

    if (state == StageState.concluded) {
      colorIcon = color;
    }

    if (state == StageState.working) {
      colorIcon = color.withOpacity(opacity);
    }

    final size = rect.width / 1.5;
    final area = size * size;
    final radius = math.sqrt(area * value / 4);

    final paint = Paint()..color = colorIcon;
    canvas.drawCircle(rect.center, radius, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTRB(0.0, 0.0, size.width, size.height);

    for (var wave = 3; wave >= 0; wave--) {
      if (state == StageState.working) {
        circle(canvas, rect, wave + _animation.value);
      } else {
        circle(canvas, rect, 1);
      }
    }
  }

  @override
  bool shouldRepaint(_CirclePainter oldDelegate) => true;
}
