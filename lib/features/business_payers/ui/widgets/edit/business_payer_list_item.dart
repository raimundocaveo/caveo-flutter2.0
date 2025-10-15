import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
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
          description: viewModel.payerAPIModel?.name ?? '-',
        ),
        BusinessPayerItem(
          icon: Icons.business_center_outlined,
          title: 'CNPJ',
          description: EnterpriseDocumentNumberValueObject.safeCreate(
                  viewModel.payerAPIModel?.documentNumber ?? '-')
              .formattedValue,
        ),
        BusinessPayerItem(
          icon: Icons.location_on_outlined,
          title: 'Endereço',
          description: viewModel.payerAPIModel?.fullAddress ?? '-',
        ),
        BusinessPayerItem(
          icon: Icons.email_outlined,
          title: 'Email',
          description: viewModel.payerAPIModel?.email ?? '-',
          onTap: () {
            Navigator.pushNamed(
              context,
              AccountingAppRoutes.businessPayerEditEmail,
            );
          },
        ),
      ],
    );
  }
}
