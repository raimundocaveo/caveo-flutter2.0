import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/cnpj.dart';
import '../../../shared/utils/cpf.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

abstract class ClientDetailsViewModelProtocol extends ChangeNotifier {
  Cliente get client;
  void didTapDeleteClient();
  void didTapEditClient();
}

class ClientDetailsView<ViewModel extends ClientDetailsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const ClientDetailsView({super.key, required this.viewModel});

  List<Widget> get _legalInfo {
    if (viewModel.client.personKind == 'FISICA') {
      return [
        ItemClient(
          title: 'Nome',
          subtile: viewModel.client.name,
          icon: Icons.person_outline,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'CPF',
          subtile: CPF.format(viewModel.client.documentNumber ?? ''),
          icon: Icons.wallet,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'Endereço',
          subtile: viewModel.client.address(),
          icon: Icons.place_outlined,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'Email',
          subtile: viewModel.client.financialEmail,
          icon: Icons.email_outlined,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'Telefone',
          subtile: viewModel.client.financialPhone,
          icon: Icons.phone_outlined,
        ),
      ];
    }
    return [
      ItemClient(
        title: 'Nome ',
        subtile: viewModel.client.name,
        icon: Icons.person_outline,
      ),
      const SizedBox(height: 24),
      ItemClient(
        title: 'Nome Fantasia',
        subtile: viewModel.client.commercialName,
        icon: Icons.person_outline,
      ),
      const SizedBox(height: 24),
      ItemClient(
        title: 'CNPJ',
        subtile: CNPJ.format(viewModel.client.documentNumber ?? ''),
        icon: Icons.wallet_outlined,
      ),
      const SizedBox(height: 24),
      ItemClient(
        title: 'Endereço',
        subtile: viewModel.client.address(),
        icon: Icons.place_outlined,
      ),
      const SizedBox(height: 24),
      ItemClient(
        title: 'Email do contato comercial',
        subtile: viewModel.client.financialEmail,
        icon: Icons.email_outlined,
      ),
      const SizedBox(height: 24),
      ItemClient(
        title: 'Telefone do contato comercial',
        subtile: viewModel.client.financialPhone,
        icon: Icons.phone_outlined,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: const Text(
          'Detalhes do cliente',
          style: ApplicationTypography.appbarText,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop<bool>(context, false);
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        actions: <Widget>[
          PopupMenuButton(
            elevation: 1,
            position: PopupMenuPosition.under,
            onCanceled: () {
              Navigator.pop<bool>(context, false);
            },
            onSelected: (value) {
              if (value == 1) {
                Navigator.pop<bool>(context, false);

                viewModel.didTapEditClient();
              } else {
                Navigator.pop<bool>(context, false);

                viewModel.didTapDeleteClient();
              }
            },
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            child: const SizedBox(
              width: 60,
              child: Icon(Icons.more_vert_sharp),
            ),
            itemBuilder: (_) {
              showDialog(
                  context: context,
                  builder: (context) {
                    return Container();
                  });
              return [
                PopupMenuItem(
                  value: 1,
                  child: Text(
                    'Editar',
                    style: ApplicationTypography.poppinsRegularDarkGray(14),
                  ),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Text(
                    'Excluir',
                    style: ApplicationTypography.poppinsRegularDarkGray(14).copyWith(color: Colors.red),
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            children: _legalInfo,
          ),
        ),
      ),
    );
  }
}

class ItemClient extends StatelessWidget {
  final String title;
  final String? subtile;
  final IconData icon;

  const ItemClient({super.key, required this.title, required this.subtile, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: ApplicationColors.lightGrey),
            const SizedBox(width: 8),
            Text(title, style: ApplicationTypography.poppinsMediumLightGray02(14))
          ],
        ),
        const SizedBox(height: 4),
        Text(subtile ?? '-', style: ApplicationTypography.poppinsRegularDarkGray(16)),
      ],
    );
  }
}
