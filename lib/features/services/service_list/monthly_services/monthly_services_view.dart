import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../localization/localization.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import 'components/monthly_service_item.dart';
import 'components/monthly_service_list/monthly_service_list.dart';

abstract class MonthlyServicesViewModelProtocol
    with ChangeNotifier
    implements MonthlyServiceItemDelegate {
  List<(String, MonthlyServiceListViewModelProtocol)> get tabs;
  bool get isLoading;

  void Function()? onTapNewService;
  void Function(Localization l10n, String error)? onFailure;

  void loadContent();
}

class MonthlyServicesView extends StatelessWidget {
  final TabController tabController;
  final MonthlyServicesViewModelProtocol viewModel;
  const MonthlyServicesView({
    super.key,
    required this.tabController,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Agenda de plantões',
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Tokens.colors.brand.s700,
        onPressed: () {
          viewModel.onTapNewService?.call();
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const SizedBox(height: 32),
          TabBar(
            isScrollable: true,
            controller: tabController,
            labelColor: Tokens.colors.brand.s700,
            unselectedLabelColor: Tokens.colors.neutralDark.s500,
            indicatorColor: Tokens.colors.brand.s700,
            tabs: viewModel.tabs.map((tab) {
              final (title, _) = tab;
              return Tab(text: title);
            }).toList(),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: AnimatedBuilder(
              animation: viewModel,
              builder: ((_, _) {
                if (viewModel.isLoading) return const LoadingPlaceholder();
                return TabBarView(
                  controller: tabController,
                  children: viewModel.tabs.map((tab) {
                    final (_, content) = tab;
                    return MonthlyServiceList(
                      viewModel: content,
                      delegate: viewModel,
                    );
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
