import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/localize.dart';
import 'components/monthly_service_list/monthly_service_list.dart';

abstract class MonthlyServicesViewModelProtocol with ChangeNotifier {
  List<(String, MonthlyServiceListViewModelProtocol)> get tabs;
  bool get isLoading;

  void Function()? onTapNewService;
  void Function(Localization l10n, String error)? onFailure;

  void loadContent();
}

class MonthlyServicesView extends StatelessWidget {
  final TabController tabController;
  final MonthlyServicesViewModelProtocol viewModel;
  const MonthlyServicesView({super.key, required this.tabController, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).primaryColor,
        onPressed: () {
          viewModel.onTapNewService?.call();
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const SizedBox(height: 32),
          TabBar(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            isScrollable: true,
            labelColor: AppColors.blue01,
            labelPadding: const EdgeInsets.symmetric(horizontal: 20),
            indicatorColor: AppColors.baseBlue01,
            labelStyle: AppFonts.golosTextBold(14, AppColors.blue01),
            unselectedLabelColor: AppColors.lightGrey,
            unselectedLabelStyle: AppFonts.golosTextMedium(14, AppColors.lightGrey),
            controller: tabController,
            tabs: viewModel.tabs.map((tab) {
              final (title, _) = tab;
              return Text(title);
            }).toList(),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: AnimatedBuilder(
              animation: viewModel,
              builder: ((_, __) {
                if (viewModel.isLoading) return const LoadingPlaceholder();
                return TabBarView(
                  controller: tabController,
                  children: viewModel.tabs.map((tab) {
                    final (_, content) = tab;
                    return MonthlyServiceList(viewModel: content);
                  }).toList(),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
