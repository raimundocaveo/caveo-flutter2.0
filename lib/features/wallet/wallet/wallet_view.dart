import 'package:flutter/material.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/document_item/document_item_view.dart';
import '../components/document_listing.dart';

abstract class WalletViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  List<DocumentItemViewModelProtocol> get personalDocumentsViewModels;
  List<DocumentItemViewModelProtocol> get companyDocumentsViewModels;

  void didTapAddDocument();
}

class WalletView<ViewModel extends WalletViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const WalletView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.myFilesTitle),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: viewModel.didTapAddDocument,
        child: const Icon(Icons.add),
      ),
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
              _documentListWidget(viewModels: viewModel.companyDocumentsViewModels),
              SliverList(
                delegate: SliverChildListDelegate([
                  DocumentSection(title: l10n.personalDocumentLabel),
                ]),
              ),
              _documentListWidget(viewModels: viewModel.personalDocumentsViewModels),
              const SliverToBoxAdapter(child: SizedBox(height: 90)),
            ],
          );
        },
      ),
    );
  }

  Widget _documentListWidget({required List<DocumentItemViewModelProtocol> viewModels}) {
    if (viewModels.isEmpty) {
      return SliverList(
        delegate: SliverChildListDelegate([
          Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                Localize.instance.l10n.emptyLabel,
                style: ApplicationTypography.poppinsMedium(
                  16,
                  ApplicationColors.black66,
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
