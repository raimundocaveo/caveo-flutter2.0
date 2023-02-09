import 'package:flutter/material.dart';

import '../../../support/components/default_scaffold.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';

abstract class SelectReportYearViewModelProtocol with ChangeNotifier {
  String get year;
  int get calendarLength;

  String monthLabel(int index);
  void didTapMonth(int index);
  void didTapLastYear();
  void didTapNextYear();
}

class SelectReportYearView<ViewModel extends SelectReportYearViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const SelectReportYearView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultScaffold(
      title: l10n.monthlyReportTitle,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: viewModel.didTapLastYear,
                            icon: const Icon(Icons.keyboard_arrow_left_rounded),
                          ),
                          Text(
                            viewModel.year,
                            style: ApplicationTypography.poppinsRegularDarkGray(20),
                          ),
                          IconButton(
                            onPressed: viewModel.didTapNextYear,
                            icon: const Icon(Icons.keyboard_arrow_right_rounded),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, index) {
                      return ListTile(
                        onTap: () => viewModel.didTapMonth(index),
                        minLeadingWidth: 6,
                        leading: Container(
                          height: 40,
                          width: 4,
                          color: ApplicationColors.baseBlue02,
                        ),
                        title: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Text(
                                viewModel.monthLabel(index),
                                style: ApplicationTypography.poppinsSemiBoldDarkGray(20),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                viewModel.year,
                                style: ApplicationTypography.poppinsRegularDarkGray(20),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: viewModel.calendarLength,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
