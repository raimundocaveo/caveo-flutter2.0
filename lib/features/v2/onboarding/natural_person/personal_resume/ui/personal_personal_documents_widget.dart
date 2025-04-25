import 'package:flutter/material.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import 'edit_personal_documents/ui/edit_personal_document_number_screen.dart';
import 'edit_personal_documents/ui/edit_personal_social_number_screen.dart';
import 'personal_resume_box_widget.dart';

class PersonalDocuments extends StatelessWidget {
  const PersonalDocuments({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Documentos pessoais',
      data: [
        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'RG',
              value: '98.765.432-1',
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
              value: '987.654.321-00',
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
