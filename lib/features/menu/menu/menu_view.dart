import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/components/user_profile_widget.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../components/list_tile_switch.dart';
import '../components/menu_item.dart';

abstract class MenuViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasNotCompany;
  String get userPhotoUrl;
  String get userName;
  String get crmNumber;
  bool get switchValue;
  String get cnpjNumber;
  bool get isLoadingSwitch;

  void didTapSign();
  void didTapBank();
  void didTapHelpMe();
  void didTapMyData();
  void didTapSignOut();
  void didTapMyWallet();
  void didTapCustomers();
  void didTapCompanyWallet();
  void didTapSendDocuments();
  void didTapMoreInformations();
  void didTapSwitch(bool? state);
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
        decoration: CaveoGradients.gradientBlue,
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
                    expandedHeight: 160,
                    backgroundColor: ApplicationColors.transparent,
                    flexibleSpace: FlexibleSpaceBar(
                      background: UserProfileWidget(
                        expanded: true,
                        photoUrl: viewModel.userPhotoUrl,
                        userName: viewModel.userName,
                        crmNumber: viewModel.crmNumber,
                        cnpjNumber: viewModel.cnpjNumber,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        _companySwitchWidget(),
                        const Divider(),
                        MenuItem(
                          label: _l10n.myAccountTitle,
                          icon: FontAwesomeIcons.userDoctor,
                          onTap: viewModel.didTapMyData,
                        ),
                        MenuItem(
                          label: _l10n.clientsLabel,
                          icon: FontAwesomeIcons.hospital,
                          onTap: viewModel.didTapCustomers,
                        ),
                        MenuItem(
                          label: _l10n.signatureTitle,
                          icon: FontAwesomeIcons.moneyCheckDollar,
                          onTap: viewModel.didTapSign,
                        ),
                        MenuItem(
                          label: _l10n.documentCollectionTitle,
                          icon: FontAwesomeIcons.fileCirclePlus,
                          onTap: viewModel.didTapSendDocuments,
                        ),
                        MenuItem(
                          label: _l10n.cadastralStatusTitle,
                          icon: FontAwesomeIcons.envelopeOpenText,
                          onTap: viewModel.didTapCompanyRegistration,
                        ),
                        MenuItem(
                          label: _l10n.dataBankTitle,
                          icon: FontAwesomeIcons.buildingColumns,
                          onTap: viewModel.didTapBank,
                        ),
                        MenuItem(
                          label: _l10n.myFilesTitle,
                          icon: FontAwesomeIcons.file,
                          onTap: viewModel.didTapMyWallet,
                        ),
                        MenuItem(
                          label: _l10n.companyFilesTitle,
                          icon: FontAwesomeIcons.building,
                          onTap: viewModel.didTapCompanyWallet,
                        ),
                        MenuItem(
                          label: _l10n.helpMeLabel,
                          icon: FontAwesomeIcons.circleInfo,
                          onTap: viewModel.didTapHelpMe,
                        ),
                        MenuItem(
                          label: _l10n.logoutLabel,
                          icon: FontAwesomeIcons.arrowRightFromBracket,
                          onTap: viewModel.didTapSignOut,
                        ),
                      ],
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

  Widget _companySwitchWidget() {
    if (viewModel.hasNotCompany) return const SizedBox.shrink();

    return ListTileSwitch(
      isLoading: viewModel.isLoadingSwitch,
      leadingIcon: FontAwesomeIcons.userGear,
      title: _l10n.isThecompanyActiveInputTitle,
      subtitle: _l10n.clickForInformationMessage,
      onTap: viewModel.didTapMoreInformations,
      switchValue: viewModel.switchValue,
      onChangedSwitch: viewModel.didTapSwitch,
    );
  }
}
