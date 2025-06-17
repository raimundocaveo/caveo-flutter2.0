import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../natural_person/personal_resume/ui/personal_resume_box_widget.dart';
import '../../../domain/models/legal_person.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../address/address_type_screen.dart';
import '../partners_screen.dart';
import '../trading_name_screen.dart';

class EnterpriseData extends StatelessWidget {
  const EnterpriseData({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();
    return PersonResumeBoxWidget(
      title: 'Dados da empresa',
      data: [
        InputInfoCard(
          rows: [
            InputInfoRow(
              label: 'Nome fantasia',
              value: viewModel.enterpriseTradingName,
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const TradingNameScreen(),
                  ),
                );
              },
              subText: 'Nome empresarial: ${viewModel.enterpriseLegalName}',
            ),
            _renderAddressTypeTag(viewModel.enterpriseAddressType, () {
              Navigator.of(context).push(
                context.createPageUpTransition(
                  const AddressTypeScreen(),
                ),
              );
            }),
            InputInfoRow(
              label: 'Sócios',
              value: _renderPartnersTag(
                viewModel.hasOtherPartners,
              ),
              onTap: () {
                Navigator.of(context).push(
                  context.createPageUpTransition(
                    const PartnersScreen(),
                  ),
                );
              },
            ),
          ],
        )
      ],
    );
  }

  InputInfoRow _renderAddressTypeTag(
    EnterpriseAddressType enterpriseAddressType,
    void Function() onTap,
  ) {
    switch (enterpriseAddressType) {
      case EnterpriseAddressType.virtualCaveo:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço Virtual Caveo',
          onTap: onTap,
          tag: 'GRÁTIS POR 1 ANO',
          subText: 'R\$ 73,00/mês após período de 1 ano',
        );
      case EnterpriseAddressType.physical:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço próprio',
          onTap: onTap,
        );
    }
  }

  String _renderPartnersTag(bool hasOtherPartners) {
    switch (hasOtherPartners) {
      case true:
        return 'Mais de um sócio';
      case false:
        return 'Não há outros sócios';
    }
  }
}
