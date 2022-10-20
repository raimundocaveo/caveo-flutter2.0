import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/components/default_tab_bar.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/list_view_client.dart';

abstract class ClientListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  List<String> get personTypes;
  List<Cliente> get allLegalPerson;
  List<Cliente> get allNaturalPerson;

  void didTapClient(Cliente client);
  void didTapAddClient();
}

class ClientListView<ViewModel extends ClientListViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final TabController tabController;

  const ClientListView({super.key, required this.viewModel, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text(l10n.clientsLabel, style: ApplicationTypography.appbarText),
        bottom: DefaultTabBar(
          controller: tabController,
          tabs: viewModel.personTypes,
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          backgroundColor: ApplicationColors.baseBlue01,
          onPressed: viewModel.didTapAddClient,
          child: const Icon(Icons.add),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return TabBarView(
            controller: tabController,
            children: [
              ListViewClient(
                clientList: viewModel.allLegalPerson,
                onClientSelected: viewModel.didTapClient,
              ),
              ListViewClient(
                clientList: viewModel.allNaturalPerson,
                onClientSelected: viewModel.didTapClient,
              ),
            ],
          );
        },
      ),
    );
  }
}
