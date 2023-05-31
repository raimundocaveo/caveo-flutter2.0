import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/placeholders/text_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/service_item/service_item_view.dart';

abstract class ServiceListingViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get clientName;
  List<ServiceItemViewModelProtocol> get clientItemViewModels;

  void didTapNextStep();
}

class ServiceListingView extends StatelessWidget {
  final ServiceListingViewModelProtocol viewModel;

  const ServiceListingView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.serviceListingBuildInvoiceLabel,
      body: DefaultScrollView(
        hasScrollBody: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (context, snapshot) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      l10n.serviceListingServicesListingLabel,
                      style: AppFonts.golosTextSemiBold(16, AppColors.black),
                    ),
                  ),
                  Row(
                    children: [
                      const SvgViewer(assetPath: Constants.icCompanyPath),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          viewModel.clientName,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.golosTextRegular(14, AppColors.black),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  _serviceItemListWidget(l10n),
                  SafeArea(
                    child: RoundedButton(
                      flat: true,
                      flatColor: AppColors.green,
                      flatBorderColor: AppColors.green,
                      onPressed: viewModel.didTapNextStep,
                      label: l10n.serviceListingContinueInputTitle,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _serviceItemListWidget(Localization l10n) {
    if (viewModel.clientItemViewModels.isNotEmpty) {
      return Expanded(
        child: ListView.separated(
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemCount: viewModel.clientItemViewModels.length,
          itemBuilder: _serviceItemBuilder,
        ),
      );
    }

    return Expanded(
      child: Center(
        child: TextPlaceholder(
          title: l10n.serviceListingNotFoundServiceLabel,
          message: l10n.serviceListingNotFoundServiceInputHint,
        ),
      ),
    );
  }

  Widget _serviceItemBuilder(BuildContext context, int index) {
    final clientItemViewModel = viewModel.clientItemViewModels.elementAt(index);
    return ServiceItemView(viewModel: clientItemViewModel);
  }
}
