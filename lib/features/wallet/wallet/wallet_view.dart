import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_listing.dart';

abstract class WalletViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasStatements;
  List<DocumentItemViewModelProtocol> get personalDocumentsViewModels;
  List<DocumentItemViewModelProtocol> get companyDocumentsViewModels;
  List<DocumentItemViewModelProtocol> get statementDocumentsViewModels;

  void didTapAddDocument();
  void didTapStatements();
}

class WalletView<ViewModel extends WalletViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const WalletView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.myFilesTitle,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: viewModel.didTapAddDocument,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate([
                  DocumentSection(title: l10n.companyDocumentLabel),
                ]),
              ),
              _documentListWidget(
                l10n: l10n,
                viewModels: viewModel.companyDocumentsViewModels,
              ),
              SliverToBoxAdapter(child: _statementSessionWidget(l10n: l10n)),
              SliverList(
                delegate: SliverChildListDelegate([
                  DocumentSection(title: l10n.personalDocumentLabel),
                ]),
              ),
              _documentListWidget(
                l10n: l10n,
                viewModels: viewModel.personalDocumentsViewModels,
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 90)),
            ],
          );
        },
      ),
    );
  }

  Widget _statementSessionWidget({required Localization l10n}) {
    if (!viewModel.hasStatements) return const SizedBox.shrink();

    return ListTile(
      minLeadingWidth: 20,
      onTap: viewModel.didTapStatements,
      contentPadding: const EdgeInsets.symmetric(horizontal: 26),
      leading: const Icon(
        Icons.folder,
        size: 20,
        color: ApplicationColors.blue,
      ),
      title: Text(
        l10n.walletStatementLabel,
        style: AppFonts.golosTextRegular(
          14,
          ApplicationColors.grey,
        ),
      ),
    );
  }

  Widget _documentListWidget({required List<DocumentItemViewModelProtocol> viewModels, required Localization l10n}) {
    if (viewModels.isEmpty) {
      return SliverList(
        delegate: SliverChildListDelegate([
          Center(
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
          ),
        ]),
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
