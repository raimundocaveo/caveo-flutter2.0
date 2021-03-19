import 'package:flutter/material.dart';

class SkipButton extends StatelessWidget {
  final Function onPressed;
  final String label;

  const SkipButton({Key key, @required this.onPressed, this.label = "Pular"})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: RaisedButton(
        onPressed: onPressed,
        child: Text(label),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
      ),
    );
  }
}
