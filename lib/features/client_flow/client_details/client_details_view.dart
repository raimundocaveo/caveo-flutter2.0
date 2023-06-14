import 'package:flutter/material.dart';

import '../../../models/client.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/client_info/client_info_view.dart';

abstract class ClientDetailsViewModelProtocol extends ChangeNotifier {
  Client get client;
  ClientInfoViewModelProtocol get clientInfoViewModel;
  void didTapEditClient();
  void didTapPreviousStep();
  void didTapDeleteClient();
}

class ClientDetailsView<ViewModel extends ClientDetailsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const ClientDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.clientDetailsLabel,
      actions: [
        PopupMenuButton(
          position: PopupMenuPosition.under,
          onSelected: (_) => viewModel.didTapDeleteClient(),
          child: const SizedBox(
            width: 60,
            child: Icon(
              Icons.more_vert_sharp,
              color: ApplicationColors.white,
            ),
          ),
          itemBuilder: (_) {
            return [
              PopupMenuItem(
                value: Constants.firstItem,
                child: Text(
                  l10n.deleteLabel,
                  style: AppFonts.golosTextRegular(14, AppColors.lightRed),
                ),
              ),
            ];
          },
        ),
      ],
      floatingActionButton: _editDataWidget(),
      body: DefaultScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ClientInfoView(viewModel: viewModel.clientInfoViewModel),
        ),
      ),
    );
  }

  Widget _editDataWidget() {
    return RoundedButton(
      label: 'Editar informações',
      flatBorderColor: AppColors.green,
      onPressed: viewModel.didTapEditClient,
      flatTextColor: AppColors.green,
      flat: true,
      flatColor: AppColors.white,
    );
  }
}
