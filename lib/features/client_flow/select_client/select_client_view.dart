import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/client_list/client_list_view.dart';

abstract class SelectClientViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get filterWord;
  String get appBarTitle;
  bool get isButton;
  List<String> get personTypes;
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

  Widget get _icon {
    if (viewModel.isButton) {
      return SvgPicture.asset(
        Constants.icAddHospitalPath,
        color: Colors.white,
      );
    }
    return const Icon(FontAwesomeIcons.personCirclePlus);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: viewModel.appBarTitle,
      // appBar: AppBar(
      //   centerTitle: true,
      //   flexibleSpace: Container(
      //     decoration: BoxDecorationApp.baseGradientBackground,
      //   ),
      //   title: Text(
      //     viewModel.appBarTitle,
      //     style: AppFonts.golosTextMedium(18, AppColors.white),
      //   ),
      //   bottom: DefaultTabBar(
      //     controller: tabController,
      //     tabs: viewModel.personTypes,
      //   ),
      // ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return FloatingActionButton(
            backgroundColor: ApplicationColors.blueHight,
            onPressed: viewModel.didTapAddClient,
            child: _icon,
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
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
                  l10n.selectOrSearchClientMessage,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
                ),
              ),
              const SizedBox(height: 16),
              SearchTextInput(
                onChanged: viewModel.filter,
                hintText: l10n.searchByNameInputHint,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 30, 12, 12),
                child: Text(
                  'Pessoas jurídicas (1)',
                  style: AppFonts.golosTextMedium(14, AppColors.grey),
                ),
              ),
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
