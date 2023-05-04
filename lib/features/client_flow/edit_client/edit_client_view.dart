import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/cliente_model.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../components/client_info/client_info_view.dart';

abstract class EditClientViewModelProtocol extends ChangeNotifier {
  Cliente get client;
  bool get hasModifiedData;
  String? get emailErrorText;
  String? get nameErrorText;
  String? get phoneNumberErrorText;
  ClientInfoViewModelProtocol get clientInfoViewModel;

  void didTapUpdate();
  void didTapPreviousStep();
  void updateName(String name);
  void updateEmail(String email);
  void updatePhone(String phone);
  void updateDescriptionField(String description);
}

class EditClientView<ViewModel extends EditClientViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const EditClientView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        leading: IconButton(
          onPressed: viewModel.didTapPreviousStep,
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          l10n.editClientLabel,
          style: AppFonts.golosTextMedium(18, AppColors.white),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: ClientInfoView(
                viewModel: viewModel.clientInfoViewModel,
                nameErrorText: viewModel.nameErrorText,
                emailErrorText: viewModel.emailErrorText,
                phoneNumberErrorText: viewModel.phoneNumberErrorText,
                updateName: viewModel.updateName,
                updatePhone: viewModel.updatePhone,
                updateEmail: viewModel.updateEmail,
                updateDescription: viewModel.updateDescriptionField,
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: RoundedButton(
          label: l10n.saveChanges,
          onPressed: () => viewModel.didTapUpdate(),
        ),
      ),
    );
  }
}
