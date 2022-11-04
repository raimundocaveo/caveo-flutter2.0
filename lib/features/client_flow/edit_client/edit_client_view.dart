import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/cnpj.dart';
import '../../../shared/utils/cpf.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

abstract class EditClientViewModelProtocol extends ChangeNotifier {
  Cliente get client;

  void updateName(String name);
  void updateEmail(String email);
  void updatePhone(String phone);

  void didTapUpdate();
}

class EditClientView<ViewModel extends EditClientViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const EditClientView({super.key, required this.viewModel});
  List<Widget> get _legalInfo {
    if (viewModel.client.personKind == 'FISICA') {
      return [
        ItemClient(
          title: 'Nome',
          isChanged: true,
          subtile: viewModel.client.name,
          icon: Icons.person_outline,
          onChange: viewModel.updateName,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'CPF',
          isChanged: false,
          subtile: CPF.format(viewModel.client.documentNumber ?? ''),
          icon: Icons.wallet,
        ),
        const SizedBox(height: 24),
        ItemClient(
          isChanged: false,
          title: 'Endereço',
          subtile: viewModel.client.address(),
          icon: Icons.place_outlined,
        ),
        const SizedBox(height: 24),
        ItemClient(
          isChanged: true,
          title: 'Email',
          subtile: viewModel.client.financialEmail,
          icon: Icons.email_outlined,
          onChange: viewModel.updateEmail,
        ),
        const SizedBox(height: 24),
        ItemClient(
          isChanged: true,
          title: 'Telefone',
          subtile: viewModel.client.financialPhone,
          icon: Icons.phone_outlined,
          onChange: viewModel.updatePhone,
        ),
        const SizedBox(height: 40),
      ];
    }
    return [
      ItemClient(
        isChanged: false,
        title: 'Nome ',
        subtile: viewModel.client.name,
        icon: Icons.person_outline,
        onChange: viewModel.updateName,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: false,
        title: 'Nome Fantasia',
        subtile: viewModel.client.commercialName,
        icon: Icons.person_outline,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: false,
        title: 'CNPJ',
        subtile: CNPJ.format(viewModel.client.documentNumber ?? ''),
        icon: Icons.wallet_outlined,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: false,
        title: 'Endereço',
        subtile: viewModel.client.address(),
        icon: Icons.place_outlined,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: true,
        title: 'Email do contato comercial',
        subtile: viewModel.client.financialEmail,
        icon: Icons.email_outlined,
        onChange: viewModel.updateEmail,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: true,
        title: 'Telefone do contato comercial',
        subtile: viewModel.client.financialPhone,
        icon: Icons.phone_outlined,
        onChange: viewModel.updatePhone,
      ),
      const SizedBox(height: 40),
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
        leading: IconButton(
          onPressed: () {
            Navigator.pop<bool>(context, false);
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: const Text(
          'Editar cliente',
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(children: _legalInfo),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: RoundedButton(
          label: 'Salvar',
          onPressed: () => viewModel.didTapUpdate(),
        ),
      ),
    );
  }
}

class ItemClient extends StatelessWidget {
  final String title;
  final String? subtile;
  final IconData icon;
  final bool isChanged;
  final Function(String)? onChange;

  const ItemClient({
    super.key,
    required this.title,
    required this.subtile,
    required this.icon,
    required this.isChanged,
    this.onChange,
  });

  Widget get _field {
    if (isChanged) {
      return TextFormField(
        decoration: InputDecoration(
          labelStyle: ApplicationTypography.poppinsMediumLightGray02(16),
          label: Text(title),
        ),
        style: ApplicationTypography.poppinsRegularDarkGray(16),
        initialValue: subtile,
        onChanged: onChange,
      );
    }
    return Text(subtile ?? '-', style: ApplicationTypography.poppinsRegularDarkGray(16).copyWith(color: Colors.grey));
  }

  Widget get _title {
    if (isChanged) {
      return Container();
    }

    return Row(
      children: [
        Icon(icon, color: ApplicationColors.lightGrey),
        const SizedBox(width: 8),
        Text(title, style: ApplicationTypography.poppinsMediumLightGray02(14))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _title,
        _field,
      ],
    );
  }
}
