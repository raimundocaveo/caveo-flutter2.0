import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class SelectableAnwser extends StatelessWidget {
  final String label;
  final String radioValue;
  final String groupValue;
  final bool selectBoolean;
  final void Function(String? value) onChange;

  const SelectableAnwser({
    super.key,
    required this.label,
    required this.selectBoolean,
    required this.radioValue,
    required this.groupValue,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChange(radioValue),
      child: Container(
<<<<<<< HEAD
=======
        height: MediaQuery.of(context).textScaleFactor != 1.0 
      ? 50 * MediaQuery.of(context).textScaleFactor * 1.6
      : 50, 
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border:
              selectBoolean ? Border.all(color: ApplicationColors.blue) : null,
          color: selectBoolean
              ? ApplicationColors.blue.withOpacity(0.1)
              : ApplicationColors.lightBlue,
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Expanded(
              flex: 5,
              child: Text(
                label,
                style: AppFonts.golosTextMedium(
                  14,
                  AppColors.darkGrey,
                ),
              ),
            ),
            const Spacer(),
            Radio(
              value: radioValue,
              toggleable: true,
              groupValue: groupValue,
              onChanged: onChange,
            ),
          ],
        ),
      ),
    );
  }
}
