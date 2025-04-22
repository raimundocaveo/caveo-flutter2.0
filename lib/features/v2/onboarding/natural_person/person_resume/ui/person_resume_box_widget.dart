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
    return Flex(
      direction: Axis.vertical,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        Text(
          widget.title,
          style: Tokens.typography.heading01Bold.copyWith(
            color: Tokens.colors.neutral.s900,
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s12,
        ),
        PersonalDataSection(
          data: widget.data,
        ),
      ],
    );
  }
}

class PersonalDataSection extends StatelessWidget {
  final List<Widget> data;

  const PersonalDataSection({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Tokens.spacing.s16),
      decoration: BoxDecoration(
        border: Border.all(
          color: Tokens.colors.neutral.s300,
        ),
        borderRadius: BorderRadius.circular(Tokens.spacing.s16),
      ),
      child: Flex(
        direction: Axis.horizontal,
        children: [...data],
      ),
    );
  }
}
