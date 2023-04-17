import 'package:flutter/material.dart';

import '../../../shared/components/user_profile_widget.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/menu_item.dart';

abstract class MenuViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasNotCompany;
  String get userPhotoUrl;
  String get userName;
  String get crmNumber;
  String get cnpjNumber;

  void didTapSign();
  void didTapBank();
  void didTapHelpMe();
  void didTapMyData();
  void didTapSignOut();
  void didTapMyWallet();
  void didTapCustomers();
  void didTapCompanyWallet();
  void didTapSendDocuments();
  void didTapCompanyRegistration();
}

class MenuView<ViewModel extends MenuViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final _l10n = Localize.instance.l10n;

  MenuView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: ApplicationColors.blueHight,
        child: SafeArea(
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) {
                return const LoadingPlaceholder(
                  color: ApplicationColors.white,
                );
              }

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    leading: SizedBox(
                      height: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Container(margin: const EdgeInsets.only(left: 2), child: const BackButtonNewIcon()),
                      ),
                    ),
                    leadingWidth: 90,
                    expandedHeight: 190,
                    backgroundColor: ApplicationColors.transparent,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: UserProfileWidget(
                          expanded: true,
                          photoUrl: viewModel.userPhotoUrl,
                          userName: viewModel.userName,
                          crmNumber: viewModel.crmNumber,
                          cnpjNumber: viewModel.cnpjNumber,
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        children: [
                          MenuItem(
                            label: _l10n.myAccountTitle,
                            iconPath: Constants.icPersonPath,
                            onTap: viewModel.didTapMyData,
                          ),
                          MenuItem(
                            label: _l10n.clientsLabel,
                            iconPath: Constants.icHospitalPath,
                            onTap: viewModel.didTapCustomers,
                          ),
                          MenuItem(
                            label: _l10n.signatureTitle,
                            iconPath: Constants.icDocumentMoneyPath,
                            onTap: viewModel.didTapSign,
                          ),
                          MenuItem(
                            label: _l10n.documentCollectionTitle,
                            iconPath: Constants.icDocumentEditionPath,
                            onTap: viewModel.didTapSendDocuments,
                          ),
                          MenuItem(
                            label: _l10n.cadastralStatusTitle,
                            iconPath: Constants.icBuildingPath,
                            onTap: viewModel.didTapCompanyRegistration,
                          ),
                          MenuItem(
                            label: _l10n.dataBankTitle,
                            iconPath: Constants.icBankMoneyPath,
                            onTap: viewModel.didTapBank,
                          ),
                          MenuItem(
                            label: _l10n.myFilesTitle,
                            iconPath: Constants.icDocumentsStackPath,
                            onTap: viewModel.didTapMyWallet,
                          ),
                          MenuItem(
                            label: _l10n.helpMeLabel,
                            iconPath: Constants.icCircleInterrogationPath,
                            onTap: viewModel.didTapHelpMe,
                          ),
                          MenuItem(
                            label: _l10n.logoutLabel,
                            iconPath: Constants.icLogoutPath,
                            onTap: viewModel.didTapSignOut,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
