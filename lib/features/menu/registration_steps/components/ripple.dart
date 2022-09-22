import 'dart:math' as math show sin, pi, sqrt;

import 'package:flutter/material.dart';

enum StageState { concluded, working, notCompleted }

class Ripples extends StatefulWidget {
  const Ripples({
    Key key,
    this.size = 25.0,
    this.color = Colors.green,
    this.onPressed,
    this.state = StageState.notCompleted,
  }) : super(key: key);

  final double size;
  final StageState state;
  final Color color;

  final VoidCallback onPressed;

  @override
  _RipplesState createState() => _RipplesState();
}

class _RipplesState extends State<Ripples> with TickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    if (widget.state == StageState.working) {
      _controller.repeat();
    }
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget get _checkWidget {
    if (widget.state == StageState.concluded) {
      return const Icon(
        Icons.check,
        color: Colors.white,
        size: 12,
      );
    }
    return null;
  }

  Widget _icon() {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.size),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: <Color>[widget.color, Colors.amber],
            ),
          ),
          child: ScaleTransition(
            scale: Tween(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(
                parent: _controller,
                curve: const _PulsateCurve(),
              ),
            ),
            child: _checkWidget,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CirclePainter(
        _controller,
        state: widget.state,
        color: widget.color,
      ),
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: _icon(),
      ),
    );
  }
}

class _PulsateCurve extends Curve {
  const _PulsateCurve();

  @override
  double transform(double t) {
    if (t == 0 || t == 1) {
      return 0.01;
    }
    return math.sin(t * math.pi);
  }
}

class _CirclePainter extends CustomPainter {
  final Color color;
  final StageState state;
  final Animation<double> _animation;

  _CirclePainter(
    this._animation, {
    @required this.state,
    @required this.color,
  }) : super(repaint: _animation);

  void circle(Canvas canvas, Rect rect, double value) {
    final opacity = (1.0 - (value / 4.0));
    var _color = color.withOpacity(0.2);

    if (state == StageState.concluded) {
      _color = color;
    }

    if (state == StageState.working) {
      _color = color.withOpacity(opacity);
    }

    final size = rect.width / 1.5;
    final area = size * size;
    final radius = math.sqrt(area * value / 4);

    final paint = Paint()..color = _color;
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

class CirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.lightGreen;

    canvas.drawCircle(Offset.zero, 10, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
