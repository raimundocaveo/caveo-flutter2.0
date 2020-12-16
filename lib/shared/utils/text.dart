import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HideableText extends StatefulWidget {
  final String data;
  final TextStyle style;
  final TextAlign textAlign;

  const HideableText(this.data, {Key key, this.style, this.textAlign})
      : super(key: key);

  @override
  _HideableTextState createState() => _HideableTextState();
}

class _HideableTextState extends State<HideableText> {
  bool visible = true;

  Widget _buildValue() {
    return visible
        ? Text(
            widget.data,
            style: widget.style,
          )
        : Container(
            decoration: new BoxDecoration(
                color: Color(0xFFB2BBC8),
                borderRadius: BorderRadius.circular(50)),
            child: SizedBox(
              width: 150,
              height: 25,
            ),
          );
  }

  Widget _buildToggleButton() {
    return IconButton(
      icon: Icon(visible ? Icons.remove_red_eye : Icons.visibility_off,
          color: Colors.grey, size: 20),
      color: Color(0xff12b362),
      onPressed: () {
        setState(() => visible = !visible);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [_buildValue(), _buildToggleButton()],
      ),
    );
  }
}
