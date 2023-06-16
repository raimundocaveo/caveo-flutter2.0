import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/recent_item.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';

abstract class ServiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get recentServiceTitle;
  String get recentServiceSubtitle;

  void didTapRecentService();
}

class ServiceListView extends StatelessWidget {
  final ServiceListViewModelProtocol? viewModel;
  final l10n = Localize.instance.l10n;

  ServiceListView({super.key, this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      body: Column(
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
          const Spacer(),
        ],
      ),
    );
  }

  Widget _recentServiceWidget() {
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
            title: '11 de abril de 2023',
            subtitle: 'Baukraft engenharia',
            onTap: () {},
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
