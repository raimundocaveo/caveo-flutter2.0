import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../support/components/upload_file_field.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/mask_formatters.dart';
import '../form_text_field.dart';
import '../selectable_anwser.dart';

abstract class AnswerInputViewModelProtocol {
  bool get isLoadingUploadFile;
  bool get hasSendFile;
  String get hintText;
  int get listLenght;
  String get groupValue;
  String? get inputErrorText;
  TextEditingController get controller;

  String questionLabel(int index);
  void didTapAnwser(int index);
  void updateAnwser(String anwser);
  void radioChange(String? value);
}

class AnswerInputView extends StatelessWidget {
  final String fieldKind;
  final String label;
  final AnswerInputViewModelProtocol viewModel;

  const AnswerInputView(
      {super.key,
      required this.viewModel,
      required this.fieldKind,
      required this.label});

  @override
  Widget build(BuildContext context) {
    if (fieldKind == 'text') {
      return FormTextField(
        controller: viewModel.controller,
        hintText: viewModel.hintText,
        onChange: viewModel.updateAnwser,
        errorText: viewModel.inputErrorText,
      );
    }
    if (fieldKind == 'password') {
      return FormTextField(
        controller: viewModel.controller,
        obscureText: true,
        hintText: viewModel.hintText,
        onChange: viewModel.updateAnwser,
        errorText: viewModel.inputErrorText,
      );
    }
    if (fieldKind == 'number') {
      return FormTextField(
        controller: viewModel.controller,
        input: const TextInputType.numberWithOptions(signed: true),
        hintText: viewModel.hintText,
        onChange: viewModel.updateAnwser,
        errorText: viewModel.inputErrorText,
        inputFormatters: _textFormatter(label),
      );
    }
    if (fieldKind == 'crm') {
      return FormTextField(
        controller: viewModel.controller,
        input: const TextInputType.numberWithOptions(signed: true),
        hintText: viewModel.hintText,
        onChange: viewModel.updateAnwser,
        errorText: viewModel.inputErrorText,
      );
    }

    if (fieldKind == 'multiple_choice') {
<<<<<<< HEAD
      return Column(
        children: List.generate(
          viewModel.listLenght,
          (index) {
            return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SelectableAnwser(
                  label: viewModel.questionLabel(index),
                  radioValue: viewModel.questionLabel(index),
                  groupValue: viewModel.groupValue,
                  selectBoolean:
                      viewModel.questionLabel(index) == viewModel.groupValue,
                  onChange: (response) {
                    viewModel.radioChange(response);
                    viewModel.didTapAnwser(index);
                    viewModel.updateAnwser(viewModel.questionLabel(index));
                  },
                ));
=======
      double textScaleFactor = MediaQuery.of(context).textScaleFactor;
      double height = viewModel.listLenght * 65.0;
      if (textScaleFactor > 1) {
        height *= textScaleFactor * 1.3; 
      }

      return SizedBox(
        height: height,
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemCount: viewModel.listLenght,
          itemBuilder: (_, index) {
            return SelectableAnwser(
              label: viewModel.questionLabel(index),
              radioValue: viewModel.questionLabel(index),
              groupValue: viewModel.groupValue,
              selectBoolean: viewModel.questionLabel(index) == viewModel.groupValue,
              onChange: (response) {
                viewModel.radioChange(response);
                viewModel.didTapAnwser(index);
                viewModel.updateAnwser(viewModel.questionLabel(index));
              },
            );
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
          },
        ),
      );
    }

    if (fieldKind == 'file') {
      return UploadFileField(
        onTap: () => viewModel.didTapAnwser(0),
        hasSendFile: viewModel.hasSendFile,
        isLoading: viewModel.isLoadingUploadFile,
      );
    }

    return const SizedBox.shrink();
  }

  List<TextInputFormatter>? _textFormatter(String questionLabel) {
    if (questionLabel.toLowerCase().contains(Constants.companyNumberType)) {
      return [MaskFormatters.companyNumberMask];
    }

    if (questionLabel.toLowerCase().contains(Constants.documentType)) {
      return [MaskFormatters.cpfMask];
    }

    if (questionLabel.toLowerCase().contains(Constants.phoneType)) {
      return [MaskFormatters.phoneNumberMask];
    }
  }
}
