import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../components/document_item/document_item_view.dart';

abstract class WalletDirectoryViewModelProtocol extends ChangeNotifier {
  String get pageTitle;
  bool get hasDocuments;
  List<DocumentItemViewModelProtocol> get documentsItemViewModels;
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
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (context, snapshot) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 64,
                  padding: const EdgeInsets.only(left: 26, top: 20),
                  child: Text(
                    viewModel.pageTitle,
                    style: AppFonts.golosTextSemiBold(
                      16,
                      ApplicationColors.blackColor,
                    ),
                  ),
                ),
                _selectDocumentsList(l10n),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _selectDocumentsList(Localization l10n) {
    if (!viewModel.hasDocuments) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            l10n.emptyLabel,
            style: AppFonts.golosTextMedium(
              16,
              AppColors.black66,
            ),
          ),
        ),
      );
    }

    return Column(children: _documentItemWidget());
  }

  List<Widget> _documentItemWidget() {
    return viewModel.documentsItemViewModels.map((viewModel) {
      return DocumentItemView(viewModel: viewModel);
    }).toList();
  }
}
