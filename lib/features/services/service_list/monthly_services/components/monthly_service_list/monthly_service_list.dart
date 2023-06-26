import 'package:flutter/material.dart';

import '../../../../../../shared/models/servico_model.dart';
import '../../../../../../support/components/search_text_input.dart';
import '../../../../../../support/placeholders/text_placeholder.dart';
import '../../../../../../support/styles/app_colors.dart';
import '../../../../../../support/styles/app_fonts.dart';
import '../../../../../../support/utils/localize.dart';
import '../monthly_service_item.dart';

abstract class MonthlyServiceListViewModelProtocol with ChangeNotifier {
  List<Servico> get displayedServices;
  void didChangeSearchText(String text);
}

class MonthlyServiceList extends StatelessWidget {
  final MonthlyServiceListViewModelProtocol viewModel;
  final MonthlyServiceItemDelegate delegate;
  const MonthlyServiceList({super.key, required this.viewModel, required this.delegate});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchTextInput(
                  onChanged: viewModel.didChangeSearchText,
                  hintText: l10n.defaultSearchInputHint,
                ),
                const SizedBox(height: 40),
                Text(
                  l10n.totalOfServicesLabel(viewModel.displayedServices.length),
                  style: AppFonts.golosTextMedium(14, AppColors.grey),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: viewModel,
            builder: ((_, __) {
              if (viewModel.displayedServices.isEmpty) {
                return SliverFillRemaining(
                  child: TextPlaceholder(title: l10n.emptyServiceListLabel),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      child: MonthlyServiceItem(
                        service: viewModel.displayedServices[index],
                        delegate: delegate,
                      ),
                    );
                  },
                  childCount: viewModel.displayedServices.length,
                ),
              );
            }),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}
