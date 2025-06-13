import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../natural_person/personal_resume/ui/personal_resume_box_widget.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import 'legal_resume_select_city_widget.dart';

class EnterpriseOpeningAddress extends StatelessWidget {
  const EnterpriseOpeningAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();
    return PersonResumeBoxWidget(
      title: 'Local de abertura da empresa',
      data: [
        InputInfoCard(
          children: [
            LegalResumeSelectCityWidget(
              title: viewModel.enterpriseOpeningAddress,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/onboarding/legal_person/legal_resume/edit_enterprise_address',
                );
              },
            ),
          ],
        )
      ],
    );
  }
}
