import 'package:flutter/material.dart';

import '../../../support/components/default_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';

abstract class SelectReportYearViewModelProtocol with ChangeNotifier {
  String get year;
  int get calendarLength;
  bool get isSameYear;

  String monthLabel({required int monthNumber});
  void didTapMonth({required int monthNumber});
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
                            style: AppFonts.golosTextRegular(20, AppColors.darkGrey),
                          ),
                          IconButton(
                            onPressed: viewModel.didTapNextYear,
                            icon: Icon(
                              Icons.keyboard_arrow_right_rounded,
                              color: _selectIconColor(),
                            ),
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
                        onTap: () => viewModel.didTapMonth(monthNumber: index + 1),
                        minLeadingWidth: 4,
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
                                viewModel.monthLabel(monthNumber: index + 1),
                                style: AppFonts.golosTextSemiBold(20, AppColors.darkGrey),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                viewModel.year,
                                style: AppFonts.golosTextRegular(20, AppColors.darkGrey),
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

  Color? _selectIconColor() {
    return viewModel.isSameYear ? ApplicationColors.lightGrey80 : null;
  }
}
