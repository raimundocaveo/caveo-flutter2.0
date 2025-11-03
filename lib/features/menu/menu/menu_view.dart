import 'dart:io';

import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../shared/components/previous_button.dart';
import '../../../shared/components/user_profile_widget.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/menu_item.dart';

abstract class MenuViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasNotCompany;
  bool get isCompanyOpening;
  bool get dontHaveDocumentsCollected;
  String get userPhotoUrl;
  String get userName;
  String get crmNumber;
  String get cnpjNumber;
  bool get userHasActiveBankingAccount;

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

class MenuView<ViewModel extends MenuViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  const MenuView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: Tokens.colors.darkBackground.s500,
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        leading: PreviousButton(
          icon: Icons.close,
          color: Tokens.colors.neutralLight.s50,
        ),
      ),
      body: GradientBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, _) {
              if (viewModel.isLoading) {
                return LoadingPlaceholder(
                  color: Tokens.colors.neutralLight.s50,
                );
              }
              return ListView(
                children: [
                  UserProfileWidget(
                    photoUrl: viewModel.userPhotoUrl,
                    userName: viewModel.userName,
                    crmNumber: viewModel.crmNumber,
                    cnpjNumber: viewModel.cnpjNumber,
                  ),
                  SizedBox(height: Tokens.spacing.s32),
                  Column(
                    children: [
                      MenuItem(
                        label: l10n.menuMyAccountLabel,
                        iconPath: Constants.icPersonPath,
                        onTap: viewModel.didTapMyData,
                      ),
                      // MenuItem(
                      //   label: l10n.menuClientsLabel,
                      //   iconPath: Constants.icHospitalPath,
                      //   onTap: viewModel.didTapCustomers,
                      // ),
                      MenuItem(
                        label: l10n.signatureTitle,
                        iconPath: Constants.icDocumentMoneyPath,
                        onTap: viewModel.didTapSign,
                      ).visibility(Platform.isAndroid),
                      MenuItem(
                        label: l10n.menuDocumentCollectionLabel,
                        iconPath: Constants.icDocumentEditionPath,
                        onTap: viewModel.didTapSendDocuments,
                      ).visibility(viewModel.dontHaveDocumentsCollected),
                      MenuItem(
                        label: l10n.menuCadastralStatusLabel,
                        iconPath: Constants.icBuildingPath,
                        onTap: viewModel.didTapCompanyRegistration,
                      ).visibility(viewModel.isCompanyOpening),
                      MenuItem(
                        label: l10n.menuDataBankLabel,
                        iconPath: Constants.icBankMoneyPath,
                        onTap: viewModel.didTapBank,
                      ).visibility(viewModel.userHasActiveBankingAccount),
                      MenuItem(
                        label: l10n.menuMyFilesLabel,
                        iconPath: Constants.icDocumentsStackPath,
                        onTap: viewModel.didTapMyWallet,
                      ),
                      MenuItem(
                        label: l10n.menuHelpMeLabel,
                        iconPath: Constants.icCircleInterrogationPath,
                        onTap: viewModel.didTapHelpMe,
                      ),
                      MenuItem(
                        label: l10n.logoutLabel,
                        iconPath: Constants.icLogoutPath,
                        onTap: viewModel.didTapSignOut,
                      ),
                    ],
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
