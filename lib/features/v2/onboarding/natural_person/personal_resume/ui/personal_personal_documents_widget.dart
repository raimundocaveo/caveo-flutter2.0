import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../view_models/personal_resume.viewmodel.dart';
import 'edit_personal_documents/ui/edit_personal_document_number_screen.dart';
import 'edit_personal_documents/ui/edit_personal_social_number_screen.dart';
import 'personal_resume_box_widget.dart';

class PersonalDocuments extends StatelessWidget {
  const PersonalDocuments({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return PersonResumeBoxWidget(
      title: 'Documentos pessoais',
      data: [
        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'RG',
              value: viewModel.rg,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const EditPersonalDocumentNumberScreen(),
                  ),
                );
              },
            ),
            InputInfoRow(
              label: 'CPF',
              value: viewModel.cpf,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const EditPersonalSocialNumberScreen(),
                  ),
                );
              },
            ),
          ],
        )
      ],
    );
  }
}
