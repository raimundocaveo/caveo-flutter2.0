import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import 'personal_data_item_widget.dart';

class PersonalDataListWidget extends StatefulWidget {
  final String subtitle;
  final String data;
  final VoidCallback onTap;

  const PersonalDataListWidget({
    super.key,
    required this.subtitle,
    required this.data,
    required this.onTap,
  });

  @override
  State<PersonalDataListWidget> createState() => _PersonalDataListWidgetState();
}

class _PersonalDataListWidgetState extends State<PersonalDataListWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: PersonalDataItemWidget(
            subtitle: widget.subtitle,
            data: widget.data,
          ),
        ),
        TextButton(
          onPressed: widget.onTap,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Alterar',
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.brandGreen.s600,
            ),
          ),
        ),
      ],
    );
  }
}
