import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/components/default_tab_bar.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../components/client_list/client_list_view.dart';

abstract class SelectClientViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get filterWord;
  String get appBarTitle;
  List<String> get personTypes;
  List<Cliente> get filteredByNameLegalPerson;
  List<Cliente> get filteredByNameNaturalPerson;
  ClientListViewModelProtocol get legalPersonListViewModel;
  ClientListViewModelProtocol get naturalPersonListViewModel;

  void didTapAddClient();
  void filter(String name);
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
        title: Text(
          viewModel.appBarTitle,
          style: ApplicationTypography.appbarText,
        ),
        bottom: DefaultTabBar(
          controller: tabController,
          tabs: viewModel.personTypes,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: viewModel.didTapAddClient,
        child: const Icon(FontAwesomeIcons.fileCirclePlus),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  l10n.secondTicketSolicited,
                  style: ApplicationTypography.poppinsSemiBoldDarkGray(16),
                ),
              ),
              const SizedBox(height: 16),
              SearchTextInput(
                onChanged: viewModel.filter,
                hintText: l10n.searchByNameInputHint,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: [
                    ClientListView(
                      viewModel: viewModel.legalPersonListViewModel,
                      onClientSelected: viewModel.didTapClient,
                    ),
                    ClientListView(
                      viewModel: viewModel.naturalPersonListViewModel,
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
