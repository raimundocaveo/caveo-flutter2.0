import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class SelectReportYearViewModelProtocol with ChangeNotifier {
  String get year;
  int get calendarLength;
  bool get isSameYear;

  String monthLabel({required int monthNumber});
  void didTapMonth({required int monthNumber});
  void didTapLastYear();
  void didTapNextYear();
}

class SelectReportYearView<ViewModel extends SelectReportYearViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  const SelectReportYearView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.monthlyReportTitle,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, _) {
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
                            style: AppFonts.golosTextRegular(
                              20,
                              AppColors.darkGrey,
                            ),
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
                  delegate: SliverChildBuilderDelegate((_, index) {
                    return Column(
                      children: [
                        InkWell(
                          onTap: () =>
                              viewModel.didTapMonth(monthNumber: index + 1),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 4,
                            ),
                            child: Row(
                              children: [
                                const SvgViewer(
                                  assetPath: Constants.icDividerPath,
                                  color: AppColors.blue,
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      viewModel.monthLabel(
                                        monthNumber: index + 1,
                                      ),
                                      style: AppFonts.golosTextRegular(
                                        14,
                                        AppColors.darkGrey01,
                                      ),
                                    ),
                                    Text(
                                      viewModel.year,
                                      style: AppFonts.golosTextRegular(
                                        12,
                                        AppColors.lightGrey04,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                      ],
                    );
                  }, childCount: viewModel.calendarLength),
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
