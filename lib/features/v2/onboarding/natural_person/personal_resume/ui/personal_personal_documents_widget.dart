import 'package:flutter/material.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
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
              onTap: () {},
            ),
            InputInfoRow(
              label: 'CPF',
              value: '987.654.321-00',
              onTap: () {},
            ),
          ],
        )
      ],
    );
  }
}
