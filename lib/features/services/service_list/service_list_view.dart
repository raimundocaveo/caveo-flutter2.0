import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../design-system/tokens.dart';
import '../../../models/date_range.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/recent_item.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../components/service_type_item/service_type_item_view.dart';
import '../components/service_type_item/service_type_item_view_model.dart';

abstract class ServiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get recentServiceTitle;
  String get recentServiceSubtitle;
  List<ServiceTypeItemViewModel> get serviceViewModels;
  Localization get l10n;

  void didTapRecentService();
  void didTapServiceType();
  void didTapServiceItem(DateRange dateRange);
}

class ServiceListView extends StatelessWidget {
  final ServiceListViewModelProtocol viewModel;

  const ServiceListView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Agenda de Plantões',
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: FloatingActionButton(
          backgroundColor: Tokens.colors.brand.s700,
          onPressed: viewModel.didTapServiceType,
          child: const Icon(Icons.add),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              _recentServiceWidget,
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  viewModel.l10n.serviceListLabel,
                  style: AppFonts.golosTextMedium(14, AppColors.grey),
                ),
              ),
              Expanded(child: _listOfServiceWidget),
            ],
          );
        },
      ),
    );
  }

  Widget get _recentServiceWidget {
    if (viewModel.recentServiceTitle.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            viewModel.l10n.serviceListRecentLabel,
            style: AppFonts.golosTextMedium(14, AppColors.grey),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RecentItem(
            title: viewModel.recentServiceTitle,
            subtitle: viewModel.recentServiceSubtitle,
            onTap: viewModel.didTapRecentService,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget get _listOfServiceWidget {
    if (viewModel.serviceViewModels.isEmpty) {
      return Center(
        child: Text(
          viewModel.l10n.serviceNotListLabel,
          style: AppFonts.golosTextSemiBold(14, AppColors.grey),
        ),
      );
    }
    return ListView.builder(
      itemCount: viewModel.serviceViewModels.length,
      itemBuilder: _serviceItemBuilder,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 80),
    );
  }

  Widget _serviceItemBuilder(BuildContext context, int index) {
    final serviceViewModel = viewModel.serviceViewModels.elementAt(index);

    return ServiceTypeItemView(
      viewModel: serviceViewModel,
      didTapMonthServices: viewModel.didTapServiceItem,
    );
  }
}
