import 'package:caveo/shared/components/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class RoundedButton extends StatelessWidget {
  final bool loading;
  final bool flat;
  final String label;
  final Function onPressed;
  final Color flatColor;
  final Icon leftIcon;

  const RoundedButton({
    Key key,
    @required this.label,
    this.onPressed,
    this.leftIcon,
    this.loading = false,
    this.flat = false,
    this.flatColor = const Color(0xFFE9EEF6),
  }) : super(key: key);

  Widget buildLoading() {
    final color = flat ? flatColor : Colors.white;
    return FittedBox(
      child: SpinKitThreeBounce(size: 30, color: color.withAlpha(100)),
    );
  }

  Widget buildContent(BuildContext context) {
    final textColor = flat ? Theme.of(context).primaryColor : Colors.white;
    final textWidget = Text(label,
        style:
            Theme.of(context).textTheme.bodyText2.copyWith(color: textColor));

    List<Widget> children = [];

    if (leftIcon != null) {
      children.add(Icon(
        leftIcon.icon,
        color: textColor,
        size: leftIcon.size,
      ));
      children.add(SizedBox(
        width: 16,
      ));
    }

    children.add(textWidget);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientButton(
        flat: flat,
        flatColor: flatColor,
        borderRadius: BorderRadius.circular(32.0),
        child: loading ? buildLoading() : buildContent(context),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).accentColor,
        onPressed: onPressed);
  }
}
