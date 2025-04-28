import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../domain/entities/personal_resume_model.dart';
import '../view_models/personal_resume.viewmodel.dart';
import 'edit_complementary_data/ui/edit_complementary_data_date_of_birth_screen.dart';
import 'edit_complementary_data/ui/edit_complementary_data_marital_status_screen.dart';
import 'edit_complementary_data/ui/edit_complementary_data_mother_name_screen.dart';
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
            onTap: () {
              Navigator.of(context).push(
                context.createPageUpTransition(
                  const EditComplementaryDataDateOfBirthScreen(),
                ),
              );
            },
          ),
          InputInfoRow(
            label: 'Estado civil',
            value: viewModel.maritalStatus.text,
            onTap: () {
              Navigator.of(context).push(
                context.createPageUpTransition(
                  const EditComplementaryMaritalStatusScreen(),
                ),
              );
            },
          ),
          InputInfoRow(
            label: 'Local de nascimento',
            value: viewModel.birthLocal,
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Nome da mãe',
            value: viewModel.motherName,
            onTap: () {
              Navigator.of(context).push(
                context.createPageUpTransition(
                  const EditComplementaryDataMotherNameScreen(),
                ),
              );
            },
          ),
        ])
      ],
    );
  }
}
