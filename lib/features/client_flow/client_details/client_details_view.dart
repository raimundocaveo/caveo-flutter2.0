import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../components/client_info/client_info_view.dart';

abstract class ClientDetailsViewModelProtocol extends ChangeNotifier {
  Cliente get client;
  void didTapEditClient();
  void didTapPreviousStep();
  void didTapDeleteClient();
  void onSelectedPopupMenu(int value);
  ClientInfoViewModelProtocol get clientInfoViewModel;
}

class ClientDetailsView<ViewModel extends ClientDetailsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const ClientDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(
          l10n.clientDetailsLabel,
          style: ApplicationTypography.appbarText,
        ),
        leading: IconButton(
          onPressed: viewModel.didTapPreviousStep,
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        actions: [
          PopupMenuButton(
            position: PopupMenuPosition.under,
            onSelected: viewModel.onSelectedPopupMenu,
            child: const SizedBox(
              width: 60,
              child: Icon(Icons.more_vert_sharp),
            ),
            itemBuilder: (_) {
              showDialog(
                context: context,
                builder: (_) {
                  return Container();
                },
              );
              return [
                PopupMenuItem(
                  value: 1,
                  child: Text(l10n.editLabel, style: ApplicationTypography.poppinsRegularDarkGray(14)),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Text(l10n.deleteLabel, style: ApplicationTypography.poppinsRegularRed(14)),
                ),
              ];
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          child: ClientInfoView(viewModel: viewModel.clientInfoViewModel),
        ),
      ),
    );
  }
}

class ItemClient extends StatelessWidget {
  final String title;
  final String? content;
  final IconData icon;

  const ItemClient({super.key, required this.title, required this.content, required this.icon});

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
        Text(content ?? '-', style: ApplicationTypography.poppinsRegularDarkGray(16)),
      ],
    );
  }
}
