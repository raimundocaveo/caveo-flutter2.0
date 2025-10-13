import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import 'business_payer_edit_item.dart';

class BusinessPayerListItem extends StatelessWidget {
  const BusinessPayerListItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const BusinessPayerItem(
          icon: Icons.local_hospital_outlined,
          title: 'Nome',
          description: 'Empresa XYZ Ltda',
        ),
        const BusinessPayerItem(
          icon: Icons.business_center_outlined,
          title: 'CNPJ',
          description: '',
        ),
        const BusinessPayerItem(
          icon: Icons.check_outlined,
          title: 'Descrição da atividade',
          description: 'Servico de saúde hospitalar',
        ),
        const BusinessPayerItem(
          icon: Icons.location_on_outlined,
          title: 'Endereço',
          description: 'Rua das Flores, 123',
        ),
        BusinessPayerItem(
          icon: Icons.email_outlined,
          title: 'Email',
          description: 'contato@empresa.com',
          onTap: () {},
        ),
      ],
    );
  }
}
