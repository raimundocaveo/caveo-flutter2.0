import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/cnpj.dart';
import '../../../shared/utils/cpf.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/constants.dart';

abstract class EditClientViewModelProtocol extends ChangeNotifier {
  Cliente get client;
  bool get hasModifiedData;
  String? get emailErrorText;
  String? get nameErrorText;
  String? get phoneNumberErrorText;

  void updateName(String name);
  void updateEmail(String email);
  void updatePhone(String phone);

  void didTapUpdate();
  void didTapPreviousStep();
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
          errorText: viewModel.nameErrorText,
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
          errorText: viewModel.emailErrorText,
        ),
        const SizedBox(height: 24),
        ItemClient(
          isChanged: true,
          title: 'Telefone',
          subtile: viewModel.client.financialPhone,
          icon: Icons.phone_outlined,
          onChange: viewModel.updatePhone,
          errorText: viewModel.phoneNumberErrorText,
          inputFormatters: [
            MaskTextInputFormatter(
              mask: Constants.phoneNumberMask,
              filter: {'0': RegExp(r'[0-9]')},
            )
          ],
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
        errorText: viewModel.emailErrorText,
        onChange: viewModel.updateEmail,
      ),
      const SizedBox(height: 24),
      ItemClient(
        isChanged: true,
        title: 'Telefone do contato comercial',
        subtile: viewModel.client.financialPhone,
        icon: Icons.phone_outlined,
        onChange: viewModel.updatePhone,
        errorText: viewModel.phoneNumberErrorText,
        inputFormatters: [
          MaskTextInputFormatter(
            mask: Constants.phoneNumberMask,
            filter: {'0': RegExp(r'[0-9]')},
          )
        ],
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
          onPressed: viewModel.didTapPreviousStep,
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: const Text(
          'Editar cliente',
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(children: _legalInfo),
            ),
          );
        },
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
  final String? hintText;
  final String? errorText;
  final Function(String)? onChange;
  final List<TextInputFormatter>? inputFormatters;

  const ItemClient({
    super.key,
    required this.title,
    required this.subtile,
    required this.icon,
    required this.isChanged,
    this.onChange,
    this.hintText,
    this.errorText,
    this.inputFormatters,
  });

  Widget get _field {
    if (isChanged) {
      return TextFormField(
        decoration: InputDecoration(
          label: Text(title),
          errorText: errorText,
          labelStyle: ApplicationTypography.poppinsMediumLightGray02(16),
        ),
        inputFormatters: inputFormatters,
        onChanged: onChange,
        initialValue: subtile,
        style: ApplicationTypography.poppinsRegularDarkGray(16),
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
