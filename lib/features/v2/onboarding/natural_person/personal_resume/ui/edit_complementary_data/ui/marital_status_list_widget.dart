import 'package:flutter/material.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../domain/entities/personal_resume_model.dart';
import '../../../view_models/personal_resume.viewmodel.dart';

class MaritalStatusListWidget extends StatelessWidget {
  const MaritalStatusListWidget({
    super.key,
    required this.viewModel,
  });

  final PersonalResumeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: MaritalStatus.values.map((status) {
        return Column(
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: viewModel.maritalStatus == status,
              text: status.text,
              onChanged: (value) {
                viewModel.updateMaritalStatus(status);
              },
            ),
            SizedBox(
              height: Tokens.spacing.s12,
            ),
          ],
        );
      }).toList(),
    );
  }
}
