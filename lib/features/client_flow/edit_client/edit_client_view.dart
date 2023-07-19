import 'package:flutter/material.dart';

import '../../../models/client.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/utils/localize.dart';
import '../components/client_info/client_info_view.dart';

abstract class EditClientViewModelProtocol extends ChangeNotifier {
  Client get client;
  bool get hasModifiedData;
  bool get isLoading;
  String? get emailErrorText;
  String? get secondaryEmailErrorText;
  String? get nameErrorText;
  String? get phoneNumberErrorText;
  String? get caracters;
  String get totalCaracters;
  ClientInfoViewModelProtocol get clientInfoViewModel;

  void didTapUpdate();
  void didTapPreviousStep();
  void updateName(String name);
  void updateEmail(String email);
  void updateSecondaryEmail(String email);
  void updatePhone(String phone);
  void updateDescriptionField(String? description);
}

class EditClientView<ViewModel extends EditClientViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const EditClientView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      autoResize: true,
      title: l10n.clientFlowEditClientInputTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return DefaultScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ClientInfoView(
              viewModel: viewModel.clientInfoViewModel,
              nameErrorText: viewModel.nameErrorText,
              emailErrorText: viewModel.emailErrorText,
              secondaryEmailErrorText: viewModel.secondaryEmailErrorText,
              phoneNumberErrorText: viewModel.phoneNumberErrorText,
              updateName: viewModel.updateName,
              updatePhone: viewModel.updatePhone,
              updateEmail: viewModel.updateEmail,
              updateSecondaryEmail: viewModel.updateSecondaryEmail,
              updateDescription: viewModel.updateDescriptionField,
              counterText: l10n.clientFlowTotalCaractersIndicatorLabel(
                viewModel.caracters ?? '',
                viewModel.totalCaracters,
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return RoundedButton(
            label: l10n.saveChanges,
            loading: viewModel.isLoading,
            onPressed: viewModel.didTapUpdate,
          );
        },
      ),
    );
  }
}
