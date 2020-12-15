import 'package:caveo/shared/components/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class RoundedButton extends StatelessWidget {
  final bool loading;
  final String label;
  final Function onPressed;

  const RoundedButton({
    Key key,
    @required this.label,
    this.onPressed,
    this.loading = false
  }) : super(key: key);

  Widget buildLoading() {
    return FittedBox(
      child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientButton(
      borderRadius: BorderRadius.circular(32.0),
      child: loading
          ? buildLoading()
          : Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyText2
                  .copyWith(color: Colors.white)),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).accentColor,
      onPressed: onPressed
    );
  }
}
