import 'package:flutter/widgets.dart';

class HideableText extends StatefulWidget {
  final String data;
  final TextStyle style;
  final TextAlign textAlign;

  const HideableText(this.data, {Key key, this.style, this.textAlign}) : super(key: key);

  @override
  _HideableTextState createState() => _HideableTextState();
}

class _HideableTextState extends State<HideableText> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(widget.data, style: widget.style,),
    );
  }
}
