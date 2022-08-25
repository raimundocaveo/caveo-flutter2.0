import 'package:flutter/material.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';

abstract class SelectableTaxItemViewModelProtocol with ChangeNotifier {
  int get taxId;
  String get name;
  String get date;
  String get value;
  String get status;
  bool get isSelected;

  void didUpdateSelection(bool isSelected);
}

class SelectableTaxItemView<ViewModel extends SelectableTaxItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(int id) onPressed;

  const SelectableTaxItemView({Key key, @required this.viewModel, @required this.onPressed}) : super(key: key);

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
                    style: ApplicationTypography.segoeSemiBoldGray(16),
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
                          style: ApplicationTypography.segoeRegularLightGray01(14),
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
                  style: ApplicationTypography.segoeSemiBoldDarkGray(16),
                ),
                Text(
                  viewModel.date,
                  style: ApplicationTypography.segoeRegularLightGray01(14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _didUpdateSelection(bool isSelected) {
    onPressed(viewModel.taxId);
    viewModel.didUpdateSelection(isSelected);
  }
}
