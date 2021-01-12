import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ClearableInput extends StatefulWidget {
  ClearableInput(
      {@required this.controller,
      @required this.labelText,
      this.hint,
      this.keyboardType,
      this.validator,
      this.enabled,
      this.inputFormatters,
      this.onSaved,
      this.onChange,
      this.onCleared});
  final VoidCallback onChange;
  final validator;
  final hint;
  final labelText;
  final keyboardType;
  final controller;
  final onSaved;
  final bool enabled;
  final List<TextInputFormatter> inputFormatters;
  Function onCleared = () {};

  @override
  _ClearableInputState createState() => _ClearableInputState();
}

class _ClearableInputState extends State<ClearableInput> {
  bool showCancel = false;

  String _validator(value) {
    if (value == null || value.isEmpty) {
      return 'campo vazio';
    }
    return null;
  }

  clearContent() {
    return showCancel
        ? IconButton(
            icon: Icon(Icons.cancel, color: Colors.grey, size: 20),
            color: Color(0xff12b362),
            onPressed: () {
              widget.onCleared();
              setState(() => {widget.controller.clear()});
              showCancel = false;
            },
          )
        : null;
  }

  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          enabled: widget.enabled,
          onSaved: widget.onSaved,
          inputFormatters: widget.inputFormatters,
          onChanged: (text) {
            // ignore: unnecessary_statements
            widget.onChange == null ? () => {} : widget.onChange();
            setState(() {
              showCancel = true;
            });
          },
          validator: widget.validator ?? _validator,
          controller: widget.controller,
          style: TextStyle(
              color: Theme.of(context).textTheme.bodyText1.color,
              fontSize: 16.0,
              height: 1.5),
          cursorColor: Theme.of(context).primaryColor,
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(top: -5, bottom: 0),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999)),
            ),
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).errorColor),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).errorColor),
            ),
            hintText: widget.hint,
            suffixIcon: clearContent(),
            labelText: widget.labelText,
          ),
        ),
      ],
    );
  }
}

class PasswordInput extends StatefulWidget {
  PasswordInput(
      {@required this.hint,
      @required this.controller,
      this.keyboardType,
      this.validator,
      this.onChange});
  final onChange;
  final validator;
  final hint;
  final keyboardType;
  final controller;

  @override
  _PasswordInputState createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool cachePassword = true;

  String _validator(value) {
    if (value == null || value.isEmpty) {
      return 'campo vazio';
    }
    return null;
  }

  handleShowPass() {
    return IconButton(
      icon: cachePassword
          ? Icon(Icons.visibility_off, color: Colors.grey, size: 20)
          : Icon(Icons.remove_red_eye, color: Color(0xff12b362), size: 20),
      color: Color(0xff12b362),
      onPressed: () {
        setState(() => cachePassword = !cachePassword);
      },
    );
  }

  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          onChanged: widget.onChange ?? (String string) => {},
          validator: widget.validator ?? _validator,
          controller: widget.controller,
          style: TextStyle(
              color: Theme.of(context).textTheme.bodyText1.color,
              fontSize: 16.0,
              height: 1.5),
          cursorColor: Color(0xff18a865),
          obscureText: cachePassword,
          keyboardType: widget.keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
            suffixIcon: handleShowPass(),
            contentPadding: EdgeInsets.only(top: 5, bottom: 0),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff333333)),
            ),
            hintText: widget.hint,
            labelText: widget.hint,
          ),
        ),
      ],
    );
  }
}

enum HelpBalloonPosition {
  TOP_CENTER,
  TOP_LEFT,
  TOP_RIGHT,
  BOTTOM_CENTER,
  BOTTOM_LEFT,
  BOTTOM_RIGHT
}

class HelpBalloonShapeBorder extends ShapeBorder {
  final double arrowWidth;
  final double arrowHeight;
  final double arrowArc;
  final double radius;
  final HelpBalloonPosition position;

  HelpBalloonShapeBorder(
      {this.radius = 16.0,
      this.arrowWidth = 20.0,
      this.arrowHeight = 10.0,
      this.arrowArc = 0.0,
      this.position = HelpBalloonPosition.BOTTOM_CENTER})
      : assert(arrowArc <= 1.0 && arrowArc >= 0.0);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.only(bottom: arrowHeight);

  @override
  Path getInnerPath(Rect rect, {TextDirection textDirection}) => null;

  Point arrowPositionOffset(Rect rect) {
    double x = arrowWidth;

    switch (this.position) {
      case HelpBalloonPosition.BOTTOM_CENTER:
        return Point(rect.bottomCenter.dx + x / 2, rect.bottomCenter.dy);
      case HelpBalloonPosition.BOTTOM_LEFT:
        return Point(rect.bottomLeft.dx + x / 2, rect.bottomLeft.dy);
      case HelpBalloonPosition.BOTTOM_RIGHT:
        return Point(rect.bottomRight.dx + x / 2, rect.bottomRight.dy);
      case HelpBalloonPosition.TOP_LEFT:
        return Point(rect.topLeft.dx + x / 2, rect.topLeft.dy);
      case HelpBalloonPosition.TOP_RIGHT:
        return Point(rect.topRight.dx + x / 2, rect.topRight.dy);
      case HelpBalloonPosition.TOP_CENTER:
      default:
        return Point(rect.bottomCenter.dx + x / 2, rect.topCenter.dy);
    }
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection textDirection}) {
    rect = Rect.fromPoints(
        rect.topLeft, rect.bottomRight - Offset(0, arrowHeight));
    double x = arrowWidth, y = arrowHeight, r = 1 - arrowArc;
    Point arrowOffset = arrowPositionOffset(rect);

    print(arrowOffset);

    return Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)))
      ..moveTo(arrowOffset.x, arrowOffset.y)
      ..relativeLineTo(-x / 2 * r, y * r)
      ..relativeQuadraticBezierTo(
          -x / 2 * (1 - r), y * (1 - r), -x * (1 - r), 0)
      ..relativeLineTo(-x / 2 * r, -y * r);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;
}

class HelpBalloon extends StatefulWidget {
  final String title;
  final String content;

  const HelpBalloon({Key key, this.title, this.content}) : super(key: key);

  @override
  _HelpBalloonState createState() => _HelpBalloonState();
}

class _HelpBalloonState extends State<HelpBalloon> {
  bool visible = false;

  void toggleVisibility() {
    setState(() {
      visible = !visible;
    });
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: toggleVisibility,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              Icons.info,
              color: Color(0xFF0090FF),
            ),
            SizedBox(
              width: 8,
            ),
            Text(widget.title, style: Theme.of(context).textTheme.caption)
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: Color(0xFF495460),
        shape: HelpBalloonShapeBorder(
            arrowArc: 0, position: HelpBalloonPosition.TOP_CENTER),
        shadows: [
          BoxShadow(
              color: Colors.black26, blurRadius: 4.0, offset: Offset(2, 2))
        ],
      ),
      child: GestureDetector(
        onTap: toggleVisibility,
        child: Row(
          children: [
            Expanded(
                child: Text(widget.content,
                    style: Theme.of(context)
                        .textTheme
                        .caption
                        .copyWith(color: Colors.white)))
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [
      _buildHeader(context),
    ];

    if (visible) children.add(_buildContent(context));

    return Column(children: children);
  }
}
