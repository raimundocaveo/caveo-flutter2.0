import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';

//TODO : Refatorar - Bagunça
class ClearableInput extends StatefulWidget {
  final hint;
  final length;
  final onSaved;
  final maxLines;
  final validator;
  final showLabel;
  final labelText;
  final controller;
  final keyboardType;
  final bool showMaxLimit;
  final bool? enabled;
  final Function? onCleared;
  final BorderSide? borderSide;
  final String? initialValue;
  final Function(String value)? onChange;
  final List<TextInputFormatter>? inputFormatters;

  const ClearableInput({
    super.key,
    this.hint,
    this.length = 15,
    this.enabled,
    this.onSaved,
    this.showMaxLimit = false,
    this.showLabel = true,
    this.maxLines = 1,
    this.validator,
    this.onCleared,
    this.borderSide,
    this.keyboardType,
    this.inputFormatters,
    required this.labelText,
    this.controller,
    this.onChange,
    this.initialValue,
  });

  @override
  _ClearableInputState createState() => _ClearableInputState();
}

class _ClearableInputState extends State<ClearableInput> {
  bool showCancel = false;

  BorderSide get _exceededLimit {
    if (widget.borderSide != null) return widget.borderSide!;

    return const BorderSide(color: ApplicationColors.baseBlue01);
  }

  IconButton? clearContent() {
    if (!showCancel) return null;

    return IconButton(
      icon: const Icon(
        size: 20,
        Icons.cancel,
        color: ApplicationColors.lightGrey,
      ),
      color: ApplicationColors.green,
      onPressed: () {
        setState(() => {widget.controller.clear()});
        showCancel = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          initialValue: widget.initialValue,
          maxLines: widget.maxLines,
          maxLength: widget.showMaxLimit ? widget.length : null,
          enabled: widget.enabled,
          onSaved: widget.onSaved,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChange,
          validator: widget.validator,
          controller: widget.controller,
          style: AppFonts.golosTextRegular(18, AppColors.waterGrey03),
          cursorColor: Theme.of(context).primaryColor,
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(top: -5),
            focusedBorder: UnderlineInputBorder(borderSide: _exceededLimit),
            border: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999)),
            ),
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
            ),
            hintText: widget.hint,
            suffixIcon: clearContent(),
            labelStyle: AppFonts.golosTextMedium(16, AppColors.lightGrey02),
            labelText: widget.showLabel ? widget.labelText : null,
          ),
        ),
      ],
    );
  }
}

class PasswordInput extends StatefulWidget {
  final onChange;
  final validator;
  final hint;
  final keyboardType;
  final controller;

  const PasswordInput({
    super.key,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.validator,
    this.onChange,
  });

  @override
  _PasswordInputState createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool cachePassword = true;

  String? _validator(value) {
    if (value == null || value.isEmpty) {
      return 'campo vazio';
    }
    return null;
  }

  IconButton handleShowPass() {
    return IconButton(
      icon: cachePassword
          ? const Icon(Icons.visibility_off, color: Colors.grey, size: 20)
          : const Icon(Icons.remove_red_eye, color: Color(0xff12b362), size: 20),
      color: const Color(0xff12b362),
      onPressed: () {
        setState(() => cachePassword = !cachePassword);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          onChanged: widget.onChange ?? (String string) => {},
          onSaved: widget.onChange ?? (String string) => {},
          validator: widget.validator ?? _validator,
          controller: widget.controller,
          style: AppFonts.golosTextRegular(18, AppColors.waterGrey03),
          cursorColor: const Color(0xff18a865),
          obscureText: cachePassword,
          keyboardType: widget.keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
            suffixIcon: handleShowPass(),
            contentPadding: const EdgeInsets.only(top: 5),
            focusedBorder: const UnderlineInputBorder(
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

enum HelpBalloonPosition { TOP_CENTER, TOP_LEFT, TOP_RIGHT, BOTTOM_CENTER, BOTTOM_LEFT, BOTTOM_RIGHT }

class HelpBalloonShapeBorder extends ShapeBorder {
  final double arrowWidth;
  final double arrowHeight;
  final double arrowArc;
  final double radius;
  final HelpBalloonPosition position;

  const HelpBalloonShapeBorder(
      {this.radius = 16.0,
      this.arrowWidth = 20.0,
      this.arrowHeight = 10.0,
      this.arrowArc = 0.0,
      this.position = HelpBalloonPosition.BOTTOM_CENTER})
      : assert(arrowArc <= 1.0 && arrowArc >= 0.0);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.only(bottom: arrowHeight);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path();
  }

  Point arrowPositionOffset(Rect rect) {
    final x = arrowWidth;

    switch (position) {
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
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    rect = Rect.fromPoints(rect.topLeft, rect.bottomRight - Offset(0, arrowHeight));
    double x = arrowWidth, y = arrowHeight, r = 1 - arrowArc;
    final arrowOffset = arrowPositionOffset(rect);

    print(arrowOffset);

    return Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)))
      ..moveTo(arrowOffset.x.toDouble(), arrowOffset.y.toDouble())
      ..relativeLineTo(-x / 2 * r, y * r)
      ..relativeQuadraticBezierTo(-x / 2 * (1 - r), y * (1 - r), -x * (1 - r), 0)
      ..relativeLineTo(-x / 2 * r, -y * r);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;
}

class HelpBalloon extends StatefulWidget {
  final String? title;
  final String? content;

  const HelpBalloon({super.key, this.title, this.content});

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
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: toggleVisibility,
        child: Row(
          children: [
            const Icon(
              Icons.info,
              color: Color(0xFF0090FF),
            ),
            const SizedBox(
              width: 8,
            ),
            Text(widget.title ?? 'tittle', style: Theme.of(context).textTheme.bodySmall)
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: const ShapeDecoration(
        color: Color(0xFF495460),
        shape: HelpBalloonShapeBorder(position: HelpBalloonPosition.TOP_CENTER),
        shadows: [BoxShadow(color: Colors.black26, blurRadius: 4.0, offset: Offset(2, 2))],
      ),
      child: GestureDetector(
        onTap: toggleVisibility,
        child: Row(
          children: [
            Expanded(
              child: Text(
                widget.content ?? 'content',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _buildHeader(context),
    ];

    if (visible) children.add(_buildContent(context));

    return Column(children: children);
  }
}
