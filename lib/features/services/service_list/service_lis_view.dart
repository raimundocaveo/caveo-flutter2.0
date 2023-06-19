import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/recent_item.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/service_type_item/service_type_item_view.dart';
import '../components/service_type_item/service_type_item_view_model.dart';

abstract class ServiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get recentServiceTitle;
  String get recentServiceSubtitle;
  List<ServiceTypeItemViewModel> get serviceViewModels;
  // List<Servico> get serviceList;

  void getRecentServices();
  void didTapRecentService();
  void didTapServiceItem(Map<String, dynamic> args);
}

class ServiceListView extends StatelessWidget {
  final ServiceListViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  ServiceListView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      body: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                _recentServiceWidget(),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.serviceListLabel,
                    style: AppFonts.golosTextMedium(14, AppColors.grey),
                  ),
                ),
                Expanded(
                  flex: 10,
                  child: _listOfServiceWidget(),
                ),
                const Spacer(),
              ],
            );
          }),
    );
  }

  Widget _recentServiceWidget() {
    if (viewModel.recentServiceTitle.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            l10n.serviceListRecentLabel,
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

  Widget _listOfServiceWidget() {
    if (viewModel.serviceViewModels.isEmpty) {
      return Center(
        child: Text(
          'Sem Serviços!',
          style: AppFonts.golosTextSemiBold(14, AppColors.grey),
        ),
      );
    }
    return ListView.builder(
      itemCount: viewModel.serviceViewModels.length,
      itemBuilder: _serviceItemBuilder,
      padding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  Widget _serviceItemBuilder(BuildContext context, int index) {
    final serviceViewModel = viewModel.serviceViewModels.elementAt(index);

    return ServiceTypeItemView(
      viewModel: serviceViewModel,
      onPressed: viewModel.didTapServiceItem,
    );
  }
}
