import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/document_item/document_item_view.dart';

abstract class WalletDirectoryViewModelProtocol {
  String get pageTitle;
  List<DocumentItemViewModelProtocol> get documentsViewModels;
}

class WalletDirectoryView extends StatelessWidget {
  final WalletDirectoryViewModelProtocol viewModel;

  const WalletDirectoryView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.myFilesTitle,
      body: DefaultScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 64,
              child: Padding(
                padding: const EdgeInsets.only(left: 26, top: 20),
                child: Text(
                  viewModel.pageTitle,
                  style: ApplicationTypography.poppinsSemiBold(
                    16,
                    ApplicationColors.blackColor,
                  ),
                ),
              ),
            ),
            ..._documentItemWidget(),
          ],
        ),
      ),
    );
  }

  List<Widget> _documentItemWidget() {
    return viewModel.documentsViewModels.map((viewModel) {
      return DocumentItemView(viewModel: viewModel);
    }).toList();
  }
}
