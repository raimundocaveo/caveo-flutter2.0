import 'package:flutter/material.dart';

import '../../../support/components/default_network_image.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/session_manager.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/banner_view.dart';
import '../components/custom_painter_progress_indicator.dart';
import '../components/custom_painter_semi_circle.dart';
import '../components/dropdown_item/dropdown_item_view.dart';
import '../components/rounded_button.dart';
import '../components/terms_of_use/terms_of_use_view.dart';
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
  TermsOfUseViewModelProtocol get termsOfUseViewModel;

  void didTapNextFormStep();
  void didTapShowFullSizeImage();
  void didTapPreviousFormStep();
  void didTapNextGroupQuestion();
  void setActiveButton();
}

class FormView<ViewModel extends FormViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  const FormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _bodyWidget(context),
        );
      },
    );
  }

  Widget _bodyWidget(BuildContext context) {
    if (viewModel.kind.contains('banner')) {
      return _bannerWidget();
    }

    if (viewModel.kind.contains('virtual_office_contract')) {
      return TermsOfUseView(viewModel: viewModel.termsOfUseViewModel);
    }

    return Scaffold(
      key: const ValueKey('questions'),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        surfaceTintColor: AppColors.transparent,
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
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: DefaultScrollView(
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
                        style: AppFonts.golosTextSemiBold(
                          18,
                          AppColors.darkGrey,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _descriptionFieldWidget(),
                      _contentFormWidget(context),
                      const SizedBox(height: 280),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomPaint(
              size: Size(
                _getWidthScreen(context),
                _getOneQuarterHeight(context),
              ),
              painter: CustomPainterProgressIndicator(
                progressPercentage: viewModel.progressFormValue,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomPaint(
              painter: CustomPainterSemiCircle(),
              size: Size(
                _getWidthScreen(context),
                _getOneQuarterHeight(context),
              ),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 48,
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
  }

  Widget _bannerWidget() {
    if (viewModel.kind == 'banner_start') {
      return BannerView(
        key: const ValueKey('banner_start'),
        title: viewModel.title,
        description: viewModel.description,
        iconPath: viewModel.bannerIconPath,
        onTapPreviousFormStep: viewModel.didTapPreviousFormStep,
        onTapNextGroupQuestion: viewModel.didTapNextGroupQuestion,
      );
    } else {
      return BannerView(
        key: const ValueKey('banner_end'),
        hasArcProgress: true,
        description: viewModel.description,
        title: viewModel.title,
        onTapPreviousFormStep: viewModel.didTapPreviousFormStep,
        onTapNextGroupQuestion: viewModel.didTapNextGroupQuestion,
      );
    }
  }

  Widget _contentFormWidget(BuildContext context) {
    const dropdownType = 'dropdown';

    if (viewModel.kind == 'corporate_reason') {
      return Container(
        constraints: const BoxConstraints(minHeight: 52),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.lightGrey80, width: 1.5),
        ),
        child: Center(
          child: Text(
            '${SessionManager.instance.user?.name?.toUpperCase()} LTDA',
            style: AppFonts.golosTextSemiBold(14, AppColors.darkGrey),
          ),
        ),
      );
    }

    if (viewModel.kind == dropdownType) {
      return DropdownItemView(viewModel: viewModel.dropdownItemViewModel);
    }

    if (viewModel.kind == Constants.numberType && viewModel.isZipCodeField) {
      return ZipCodeItemView(viewModel: viewModel.zipCodeItemViewModel);
    }

    if (viewModel.kind == Constants.imageHelperType) {
      viewModel.setActiveButton();

      return Center(
        child: GestureDetector(
          onTap: viewModel.didTapShowFullSizeImage,
          child: DefaultNetworkImage(
            path: viewModel.imageLink,
            height: MediaQuery.sizeOf(context).height * 0.25,
          ),
        ),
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
          style: _descriptionStyle(viewModel.description),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  TextStyle _descriptionStyle(String description) {
    const justNumbersDescription = 'Apenas números!';

    if (description.contains(justNumbersDescription)) {
      return AppFonts.golosTextSemiBold(14, AppColors.blueHight);
    }

    return AppFonts.golosTextSemiBold(14, AppColors.grey);
  }

  double _getWidthScreen(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  double _getOneQuarterHeight(BuildContext context) {
    return MediaQuery.of(context).size.height * 0.25;
  }
}
