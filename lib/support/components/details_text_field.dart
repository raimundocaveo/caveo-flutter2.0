import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/utils/input.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';

class DetailsTextField extends StatelessWidget {
  final String title;
  final String? subtile;
  final int? maxLine;
  final IconData icon;
  final bool isDisabled;
  final bool hasDescription;

  final bool isEditable;
  final String? hintText;
  final String? errorText;
  final Function(String)? onChange;
  final List<TextInputFormatter>? inputFormatters;

  const DetailsTextField({
    super.key,
    this.subtile,
    this.hintText,
    this.errorText,
    this.onChange,
    this.inputFormatters,
    this.maxLine = 1,
    this.hasDescription = false,
    required this.title,
    required this.icon,
    required this.isEditable,
    required this.isDisabled,
  });

  Widget get _contentDetailField {
    final l10n = Localize.instance.l10n;

    if (isEditable) {
      if (hasDescription) {
        return ClearableInput(
          initialValue: subtile,
          showMaxLimit: true,
          maxLines: maxLine,
          hint: l10n.descriptionLabel,
          length: Constants.maxCharacterTextField,
          labelText: title,
          onChange: onChange,
        );
      }
      return TextFormField(
        onChanged: onChange,
        initialValue: subtile,
        maxLines: maxLine,
        inputFormatters: inputFormatters,
        style: ApplicationTypography.poppinsRegularDarkGray(16),
        decoration: InputDecoration(
          label: Text(title),
          errorText: errorText,
          labelStyle: ApplicationTypography.poppinsMediumLightGray02(16),
        ),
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

  Widget get _titleDetailsWidget {
    if (isEditable) return Container();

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
      children: [_titleDetailsWidget, _contentDetailField, const SizedBox(height: 24)],
    );
  }
}
