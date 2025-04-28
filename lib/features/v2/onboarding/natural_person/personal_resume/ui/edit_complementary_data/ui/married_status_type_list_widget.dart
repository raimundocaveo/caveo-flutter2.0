import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../domain/entities/personal_resume_model.dart';
import '../../../view_models/personal_resume.viewmodel.dart';

class MarriedStatusTypeListWidget extends StatelessWidget {
  const MarriedStatusTypeListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return Column(
      children: MarriedStatusType.values.map((status) {
        return Column(
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: viewModel.marriedStatus == status,
              text: status.text,
              onChanged: (value) {
                viewModel.updateMarriedStatus(status);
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
