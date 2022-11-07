import 'package:flutter/material.dart';

import '../../client_details/client_details_view.dart';

abstract class ClientInfoViewModelProtocol {
  String get name;
  String get email;
  String get address;
  String get phoneType;
  String get emailType;
  String get phoneNumber;
  String get fantasyName;
  bool get isLegalPerson;
  String get documentType;
  String? get documentNumber;
}

class ClientInfoView<ViewModel extends ClientInfoViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const ClientInfoView({super.key, required this.viewModel});

  Widget get _nameLegalPerson {
    if (!viewModel.isLegalPerson) return const SizedBox();

    return ItemClient(
      title: 'Nome fantasia',
      content: viewModel.fantasyName,
      icon: Icons.person_outline,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ItemClient(
          title: 'Nome',
          content: viewModel.name,
          icon: Icons.person_outline,
        ),
        const SizedBox(height: 24),
        _nameLegalPerson,
        const SizedBox(height: 24),
        ItemClient(
          title: viewModel.documentType,
          content: viewModel.documentNumber,
          icon: Icons.wallet,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: 'Endereço',
          content: viewModel.address,
          icon: Icons.place_outlined,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: viewModel.emailType,
          content: viewModel.email,
          icon: Icons.email_outlined,
        ),
        const SizedBox(height: 24),
        ItemClient(
          title: viewModel.phoneType,
          content: viewModel.phoneNumber,
          icon: Icons.phone_outlined,
        ),
      ],
    );
  }
}
