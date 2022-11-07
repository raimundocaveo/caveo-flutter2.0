import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class DetailsTextField extends StatelessWidget {
  final String title;
  final String? subtile;
  final IconData icon;
  final bool isDisabled;
  final bool isEditable;
  final String? hintText;
  final String? errorText;
  final Function(String)? onChange;
  final List<TextInputFormatter>? inputFormatters;

  const DetailsTextField({
    super.key,
    required this.title,
    this.subtile,
    required this.icon,
    required this.isEditable,
    this.hintText,
    this.errorText,
    this.onChange,
    this.inputFormatters,
    required this.isDisabled,
  });

  Widget get _field {
    if (isEditable) {
      return TextFormField(
        decoration: InputDecoration(
          label: Text(title),
          errorText: errorText,
          labelStyle: ApplicationTypography.poppinsMediumLightGray02(16),
        ),
        inputFormatters: inputFormatters,
        onChanged: onChange,
        initialValue: subtile,
        style: ApplicationTypography.poppinsRegularDarkGray(16),
      );
    }
    if (isDisabled) {
      return Text(
        subtile ?? '-',
        style: ApplicationTypography.poppinsRegularDarkGray(16).copyWith(color: Colors.grey),
      );
    }

    return Text(
      subtile ?? '-',
      style: ApplicationTypography.poppinsRegularDarkGray(16),
    );
  }

  Widget get _title {
    if (isEditable) {
      return Container();
    }

    return Row(
      children: [
        Icon(icon, color: ApplicationColors.lightGrey),
        const SizedBox(width: 8),
        Text(title, style: ApplicationTypography.poppinsMediumLightGray02(14))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _title,
        _field,
        const SizedBox(height: 24),
      ],
    );
  }
}
