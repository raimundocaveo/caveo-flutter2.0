import 'package:flutter/material.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import 'personal_resume_box_widget.dart';

class PersonalComplementaryData extends StatelessWidget {
  const PersonalComplementaryData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Dados complementares',
      data: [
        InputInfoCard(rows: [
          InputInfoRow(
            label: 'Data de nascimento',
            value: '29/10/1990',
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Estado civil',
            value: 'Solteiro(a)',
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Local de nascimento',
            value: 'São Paulo, SP',
            onTap: () {},
          ),
          InputInfoRow(
            label: 'Nome da mãe',
            value: 'Maria Lourdes da Silva',
            onTap: () {},
          ),
        ])
      ],
    );
  }
}
