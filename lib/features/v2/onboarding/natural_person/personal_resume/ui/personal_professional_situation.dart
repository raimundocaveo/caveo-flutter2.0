import 'package:flutter/material.dart';

import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import 'personal_resume_box_widget.dart';

class PersonalProfessionalSituation extends StatelessWidget {
  const PersonalProfessionalSituation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Situação Profissional',
      data: [
        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'Cargo público',
              value: 'Não sou servidor público concursado',
              onTap: () {},
            ),
            InputInfoRow(
              label: 'MEI (Microempreendedor Individual)',
              value: 'Não possuo MEI ativo',
              onTap: () {},
            ),
            InputInfoRow(
              label: 'Sociedade empresarial',
              value: 'Não sou sócio em outras empresas',
              onTap: () {},
            )
          ],
        ),
      ],
    );
  }
}
