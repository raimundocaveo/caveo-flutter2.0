import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/dropdown_item/dropdown_item_view.dart';
import '../components/rounded_button.dart';
import '../components/zip_code_item/zip_code_item_view.dart';

abstract class FormViewModelProtocol with ChangeNotifier {
  String get kind;
  String get title;
  String get label;
  String get imageLink;
  String get description;
  String get labelButton;
  bool get isZipCodeField;
  bool get isDisabledButton;
  bool get isLoadingButton;
  double get progressFormValue;
  ZipCodeItemViewModelProtocol get zipCodeItemViewModel;
  AnswerInputViewModelProtocol get answerInputViewModel;
  DropdownItemViewModelProtocol get dropdownItemViewModel;

  void didTapNextFormStep();
  void didTapPreviousFormStep();
}

class FormView<ViewModel extends FormViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const FormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: viewModel.didTapPreviousFormStep,
            icon: SvgPicture.asset(
              height: 60,
              Constants.icArrowLeftPath,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SizedBox(
                    width: 320,
                    height: 5,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      child: AnimatedBuilder(
                        animation: viewModel,
                        builder: (_, __) {
                          return LinearProgressIndicator(
                            value: viewModel.progressFormValue,
                            color: ApplicationColors.blue,
                            backgroundColor: ApplicationColors.lightGrey03,
                          );
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SafeArea(
                  child: AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  viewModel.title,
                                  style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
                                ),
                                const SizedBox(height: 20),
                                _descriptionFieldWidget(),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 400),
                                  child: _contentFormWidget(),
                                ),
                                const SizedBox(height: 50),
                              ],
                            ),
                          ),
                          RoundedButton(
                            isLoading: viewModel.isLoadingButton,
                            label: viewModel.labelButton,
                            onTap: viewModel.didTapNextFormStep,
                            isDisabled: viewModel.isDisabledButton,
                          ),
                          const SizedBox(height: 20)
                        ],
                      );
                    },
                  ),
                ),
              ),
            )
          ],
        ));
  }

  Widget _contentFormWidget() {
    const dropdownType = 'dropdown';

    if (viewModel.kind == dropdownType) {
      return DropdownItemView(viewModel: viewModel.dropdownItemViewModel);
    }

    if (viewModel.kind == Constants.numberType && viewModel.isZipCodeField) {
      return ZipCodeItemView(viewModel: viewModel.zipCodeItemViewModel);
    }

    if (viewModel.kind == Constants.imageHelperType) {
      return CachedNetworkImage(
        imageUrl: viewModel.imageLink,
        placeholder: (_, __) => const LoadingPlaceholder(),
        errorWidget: (_, __, ___) => const Icon(Icons.error),
      );
    }

    return AnswerInputView(
      label: viewModel.label,
      fieldKind: viewModel.kind,
      viewModel: viewModel.answerInputViewModel,
    );
  }

  Widget _descriptionFieldWidget() {
    if (viewModel.description.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        Text(
          viewModel.description,
          style: AppFonts.golosTextSemiBold(14, AppColors.grey),
        ),
        const SizedBox(height: 36),
      ],
    );
  }
}
