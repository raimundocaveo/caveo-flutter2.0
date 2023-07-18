
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../form_text_field.dart';

abstract class ZipCodeItemViewModelProtocol {
  String? get inputErrorText;
  TextEditingController get controller;
  List<TextInputFormatter>? get inputFormatters;

  void updateAnwser(String anwser);
}

class ZipCodeItemView extends StatelessWidget {
  final ZipCodeItemViewModelProtocol viewModel;

  const ZipCodeItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FormTextField(
      controller: viewModel.controller,
      input: TextInputType.number,
      onChange: viewModel.updateAnwser,
      errorText: viewModel.inputErrorText,
      inputFormatters: viewModel.inputFormatters,
    );
  }
}
