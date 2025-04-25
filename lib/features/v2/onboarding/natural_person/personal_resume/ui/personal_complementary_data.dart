import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../view_models/personal_resume.viewmodel.dart';
import 'personal_resume_box_widget.dart';

class PersonalComplementaryData extends StatelessWidget {
  const PersonalComplementaryData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonResumeBoxWidget(
      title: 'Dados complementares',
      data: [
        InputInfoCard(rows: [
          InputInfoRow(
            label: 'Data de nascimento',
            value: viewModel.birthDate,
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Estado civil',
            value: viewModel.maritalStatus,
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Local de nascimento',
            value: viewModel.birthLocal,
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Nome da mãe',
            value: viewModel.motherName,
            onTap: () {},
          ),
        ])
      ],
    );
  }
}
