import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/components/default_tab_bar.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../components/list_view_client.dart';

abstract class SelectClientViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get filterWord;
  String get appBarTitle;
  List<String> get personTypes;
  List<Cliente> get filteredByNameLegalPerson;
  List<Cliente> get filteredByNameNaturalPerson;

  void filter(String name);
  void didTapAddClient();
  void didTapClient(Cliente client);
}

class SelectClientView<ViewModel extends SelectClientViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final TabController tabController;

  const SelectClientView({super.key, required this.viewModel, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(viewModel.appBarTitle, style: ApplicationTypography.appbarText),
        bottom: DefaultTabBar(
          controller: tabController,
          tabs: viewModel.personTypes,
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (context, snapshot) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  'Selecione ou busque o cliente',
                  style: ApplicationTypography.poppinsMediumDarkGray(16),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: TextField(
                  style: ApplicationTypography.segoeSemiBold(16, Colors.black),
                  textInputAction: TextInputAction.search,
                  onChanged: viewModel.filter,
                  decoration: InputDecoration(
                    hintText: 'busque por nome',
                    prefixIcon: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search),
                    ),
                    suffixIcon: IconButton(
                      onPressed: viewModel.didTapAddClient,
                      icon: const Icon(Icons.add),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: [
                    ListViewClient(
                      clientList: viewModel.filteredByNameLegalPerson,
                      onClientSelected: viewModel.didTapClient,
                    ),
                    ListViewClient(
                      clientList: viewModel.filteredByNameNaturalPerson,
                      onClientSelected: viewModel.didTapClient,
                    ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
