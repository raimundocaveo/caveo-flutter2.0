import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class DropdownStateViewModelProtocol {
  String get initialValue;
  List<String> get statesNames;

  void updateState(String? name);
}

class DropdownStateView extends StatelessWidget {
  final DropdownStateViewModelProtocol viewModel;

  const DropdownStateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        highlightColor: AppColors.transparent,
        splashColor: AppColors.transparent,
      ),
      child: DropdownButtonFormField<String>(
        initialValue: viewModel.initialValue,
        style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: const BorderSide(color: AppColors.lightGrey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: const BorderSide(color: AppColors.blueHight, width: 2),
          ),
          contentPadding: const EdgeInsets.all(16),
        ),
        onChanged: viewModel.updateState,
        items: viewModel.statesNames.map<DropdownMenuItem<String>>((value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }
}
