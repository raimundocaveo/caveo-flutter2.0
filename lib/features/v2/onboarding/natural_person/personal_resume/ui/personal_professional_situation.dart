import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../view_models/personal_resume.viewmodel.dart';
import 'edit_professional_data/edit_professional_data_mei.dart';
import 'edit_professional_data/edit_professional_data_partner.dart';
import 'edit_professional_data/edit_professional_data_public_servant.dart';
import 'personal_resume_box_widget.dart';

class PersonalProfessionalSituation extends StatelessWidget {
  const PersonalProfessionalSituation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return PersonResumeBoxWidget(
      title: 'Situação Profissional',
      data: [
        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'Cargo público',
              value: viewModel.publicServant,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const EditProfessionalPublicServantScreen(),
                  ),
                );
              },
            ),
            InputInfoRow(
              label: 'MEI (Microempreendedor Individual)',
              value: viewModel.hasMEI,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const EditProfessionalDataMEIScreen(),
                  ),
                );
              },
            ),
            InputInfoRow(
              label: 'Sociedade empresarial',
              value: viewModel.isPartner,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const EditProfessionalDataPartnerScreen(),
                  ),
                );
              },
            )
          ],
        ),
      ],
    );
  }
}
