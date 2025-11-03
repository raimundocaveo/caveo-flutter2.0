import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../models/pix_claim_status.dart';
import 'pix_claim_view_model.dart';
import 'screens/pix_claim_not_initialized.dart';
import 'screens/pix_claim_pending.dart';

class PixClaimView extends StatefulWidget {
  const PixClaimView({super.key});

  @override
  State<PixClaimView> createState() => _PixClaimViewState();
}

class _PixClaimViewState extends State<PixClaimView> {
  final viewModel = PixClaimViewModel();

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _bind() async {
    await viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<PixClaimViewModel>(
        builder: (context, viewModel, child) {
          return DefaultNewScaffold(
            title: 'Portabilidade PIX',
            body: RefreshIndicator(
              onRefresh: viewModel.loadContent,
              child: AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return _renderContent();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _renderContent() {
    switch (viewModel.pixClaimStatus) {
      case PixClaimStatusEnum.pending_confirmation:
        return PixClaimPending(viewModel: viewModel);
      default:
        return PixClaimNotInitialized(
          viewModel: viewModel,
          mainScreenContext: context,
        );
    }
  }
}
