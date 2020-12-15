import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ClearableInput extends StatefulWidget {
  ClearableInput({
    @required this.controller,
    @required this.labelText,
    this.hint,
    this.keyboardType,
    this.validator,
    this.enabled,
    this.inputFormatters,
    this.onSaved,
    this.onChange,
  });
  final VoidCallback onChange;
  final validator;
  final hint;
  final labelText;
  final keyboardType;
  final controller;
  final onSaved;
  final bool enabled;
  final List<TextInputFormatter> inputFormatters;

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
              setState(() => widget.controller.clear());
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

class HelpInfo extends StatefulWidget {
  final String title;
  final String content;

  const HelpInfo({Key key, this.title, this.content}) : super(key: key);

  @override
  _HelpInfoState createState() => _HelpInfoState();
}

class _HelpInfoState extends State<HelpInfo> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Tooltip(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(horizontal: 16),
        message: widget.content,
        showDuration: Duration(seconds: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(Icons.info, color: Color(0xFF0090FF),),
            SizedBox(
              width: 8,
            ),
            Text(widget.title, style: Theme.of(context).textTheme.caption)
          ],
        ),
      ),
    );
  }
}
