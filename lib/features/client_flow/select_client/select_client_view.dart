import 'package:flutter/material.dart';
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
import '../components/person_select_button.dart';

abstract class SelectClientViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get appBarTitle;
  String get currentTypePerson;
  ClientListViewModelProtocol get personListViewModel;

  void didTapAddClient();
  void filter(String name);
  void didTapClient(Cliente client);
  void didTapLegalPerson();
  void didTapNaturalPerson();
}

class SelectClientView<ViewModel extends SelectClientViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const SelectClientView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: viewModel.appBarTitle,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.blueHight,
        onPressed: viewModel.didTapAddClient,
        child: const Icon(FontAwesomeIcons.plus),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          PersonTypeButton(
                            onTap: viewModel.didTapLegalPerson,
                            label: l10n.legalPersonLabel,
                            iconPath: Constants.icBagProfilePath,
                            groupLabel: viewModel.currentTypePerson,
                          ),
                          const SizedBox(width: 16),
                          PersonTypeButton(
                            onTap: viewModel.didTapNaturalPerson,
                            label: l10n.naturalPersonLabel,
                            iconPath: Constants.icPersonPath,
                            groupLabel: viewModel.currentTypePerson,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SearchTextInput(
                        onChanged: viewModel.filter,
                        hintText: l10n.searchByNameInputHint,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 30, 0, 12),
                        child: Text(
                          viewModel.currentTypePerson,
                          style: AppFonts.golosTextMedium(14, AppColors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
                ClientListView(
                  viewModel: viewModel.personListViewModel,
                  onClientSelected: viewModel.didTapClient,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
