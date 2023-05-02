import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';

abstract class SelectableTaxItemViewModelProtocol with ChangeNotifier {
  int get taxId;
  String get name;
  String get date;
  String get value;
  String get status;
  bool get isSelected;

  void didUpdateSelection(bool? isSelected);
}

class SelectableTaxItemView<ViewModel extends SelectableTaxItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(int id) onPressed;

  const SelectableTaxItemView({super.key, required this.viewModel, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(viewModel.taxId),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: Text(
                    viewModel.name,
                    style: AppFonts.golosTextSemiBold(16, AppColors.grey),
                  ),
                ),
                AnimatedBuilder(
                  animation: viewModel,
                  builder: (_, __) {
                    return Row(
                      children: [
                        Checkbox(
                          value: viewModel.isSelected,
                          onChanged: _didUpdateSelection,
                          visualDensity: const VisualDensity(vertical: -4, horizontal: -4),
                          fillColor: MaterialStateProperty.resolveWith<Color>((states) {
                            return ApplicationColors.green;
                          }),
                        ),
                        Text(
                          viewModel.status,
                          style: AppFonts.golosTextRegular(14, AppColors.lightGrey01),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  viewModel.value,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
                ),
                Text(
                  viewModel.date,
                  style: AppFonts.golosTextRegular(14, AppColors.lightGrey01),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _didUpdateSelection(bool? isSelected) {
    onPressed(viewModel.taxId);
    viewModel.didUpdateSelection(isSelected);
  }
}
