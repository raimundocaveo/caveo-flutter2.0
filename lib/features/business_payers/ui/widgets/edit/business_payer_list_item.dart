import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_model/business_payer_viewmodel.dart';
import 'business_payer_edit_item.dart';

class BusinessPayerListItem extends StatelessWidget {
  const BusinessPayerListItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<BusinessPayerViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BusinessPayerItem(
          icon: Icons.local_hospital_outlined,
          title: 'Nome',
          description: viewModel.payerAPIModel?.name ?? '',
        ),
        BusinessPayerItem(
          icon: Icons.business_center_outlined,
          title: 'CNPJ',
          description: viewModel.payerAPIModel?.documentNumber ?? '',
        ),
        BusinessPayerItem(
          icon: Icons.check_outlined,
          title: 'Descrição da atividade',
          description: viewModel.payerAPIModel?.email ?? '',
        ),
        const BusinessPayerItem(
          icon: Icons.location_on_outlined,
          title: 'Endereço',
          description: 'Av. Paulista, 1000 - São Paulo, SP',
        ),
        BusinessPayerItem(
          icon: Icons.email_outlined,
          title: 'Email',
          description: viewModel.payerAPIModel?.email ?? '',
          onTap: () {},
        ),
      ],
    );
  }
}
