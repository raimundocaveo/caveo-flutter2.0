import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_listing.dart';
import '../components/folder.dart';

abstract class WalletViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasStatements;
  bool get hasPayslip;

  List<DocumentItemViewModelProtocol> get personalDocumentsViewModels;
  List<DocumentItemViewModelProtocol> get companyDocumentsViewModels;

  void didTapAddDocument();
  void refreshDocuments();
  void didTapStatements();
  void didTapPayslip();
}

class WalletView<ViewModel extends WalletViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;
  final l10n = Localize.instance.l10n;

  WalletView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.of(context).textScaler.scale(1.0);
    return DefaultNewScaffold(
      title: l10n.myFilesTitle,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: viewModel.didTapAddDocument,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      toolbarHeight: textScale > 1.3 ? 250 : 92,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return RefreshIndicator(
            onRefresh: () async => viewModel.refreshDocuments(),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: DocumentSection(title: l10n.companyDocumentLabel),
                ),
                SliverToBoxAdapter(
                  child: Folder(
                    title: l10n.walletStatementLabel,
                    onTap: viewModel.didTapStatements,
                  ).visibility(viewModel.hasStatements),
                ),
                _documentListWidget(
                    viewModels: viewModel.companyDocumentsViewModels),
                SliverToBoxAdapter(
                  child: DocumentSection(title: l10n.personalDocumentLabel),
                ),
                SliverToBoxAdapter(
                  child: Folder(
                    title: l10n.walletSendDocumentsPayslipLabel,
                    onTap: viewModel.didTapPayslip,
                  ).visibility(viewModel.hasPayslip),
                ),
                _documentListWidget(
                    viewModels: viewModel.personalDocumentsViewModels),
                const SliverToBoxAdapter(child: SizedBox(height: 90)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _documentListWidget(
      {required List<DocumentItemViewModelProtocol> viewModels}) {
    if (viewModels.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              l10n.emptyLabel,
              style: AppFonts.golosTextMedium(
                16,
                AppColors.black.withOpacity(0.4),
              ),
            ),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, index) {
          return DocumentItemView(
            viewModel: viewModels[index],
          );
        },
        childCount: viewModels.length,
      ),
    );
  }
}
