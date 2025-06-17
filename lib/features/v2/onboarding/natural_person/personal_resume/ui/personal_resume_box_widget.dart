import 'package:flutter/material.dart';
import '../../../../../../design-system/tokens.dart';

class PersonResumeBoxWidget extends StatefulWidget {
  final String title;
  final List<Widget> data;

  const PersonResumeBoxWidget({
    super.key,
    required this.title,
    required this.data,
  });

  @override
  State<PersonResumeBoxWidget> createState() => _PersonResumeBoxWidgetState();
}

class _PersonResumeBoxWidgetState extends State<PersonResumeBoxWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        Text(
          widget.title,
          style: Tokens.typography.heading02Medium.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s12,
        ),
        ...widget.data
      ],
    );
  }
}
