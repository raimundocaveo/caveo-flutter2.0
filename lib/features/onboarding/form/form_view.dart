import 'package:flutter/material.dart';

import '../../../support/components/default_network_image.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/banner_view.dart';
import '../components/custom_painter_semi_circle.dart';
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
  String? get bannerIconPath;
  double get progressFormValue;
  ZipCodeItemViewModelProtocol get zipCodeItemViewModel;
  AnswerInputViewModelProtocol get answerInputViewModel;
  DropdownItemViewModelProtocol get dropdownItemViewModel;

  void didTapNextFormStep();
  void didTapPreviousFormStep();
  void didTapNextGroupQuestion();
}

class FormView<ViewModel extends FormViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const FormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    const oneQuarterHeight = 4;

    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        if (viewModel.kind == 'banner_start') {
          return BannerView(
            title: viewModel.title,
            description: viewModel.description,
            iconPath: viewModel.bannerIconPath,
            onTapPreviousFormStep: viewModel.didTapPreviousFormStep,
            onTapNextGroupQuestion: viewModel.didTapNextGroupQuestion,
          );
        }

        if (viewModel.kind == 'banner_end') {
          return BannerView(
            hasArcProgress: true,
            description: viewModel.description,
            title: viewModel.title,
            onTapPreviousFormStep: viewModel.didTapPreviousFormStep,
            onTapNextGroupQuestion: viewModel.didTapNextGroupQuestion,
          );
        }

        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            leading: GestureDetector(
              onTap: viewModel.didTapPreviousFormStep,
              child: Container(
                height: 52,
                width: 52,
                margin: const EdgeInsets.only(top: 8, left: 24),
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.whiteGrey,
                ),
                child: const SvgViewer(
                  assetPath: Constants.icArrowBack,
                  color: AppColors.darkGrey01,
                ),
              ),
            ),
          ),
          body: DefaultScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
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
                  // const SizedBox(height: 20)
                ],
              ),
            ),
          ),
          floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Stack(
            children: [
              // TODO: Colocar de volta quando resolver o problema da progressão
              // Align(
              //   alignment: Alignment.bottomCenter,
              //   child: CustomPaint(
              //     size: Size(
              //       MediaQuery.of(context).size.width,
              //       MediaQuery.of(context).size.height / oneQuarterHeight,
              //     ),
              //     painter: CustomPainterProgressIndicator(progressPercentage: viewModel.progressFormValue),
              //   ),
              // ),
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomPaint(
                  size: Size(
                    MediaQuery.of(context).size.width,
                    MediaQuery.of(context).size.height / oneQuarterHeight,
                  ),
                  painter: CustomPainterSemiCircle(),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 50,
                child: RoundedButton(
                  isLoading: viewModel.isLoadingButton,
                  label: viewModel.labelButton,
                  onTap: viewModel.didTapNextFormStep,
                  isDisabled: viewModel.isDisabledButton,
                ),
              ),
            ],
          ),
        );
      },
    );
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
      return DefaultNetworkImage(path: viewModel.imageLink);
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
