import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_network_image.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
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
  void didTapNextGroupQuestion();
}

class FormView<ViewModel extends FormViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const FormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        if (viewModel.kind == 'multiple_choice') {
          return _completedSteps();
        }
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
                        child: LinearProgressIndicator(
                          value: viewModel.progressFormValue,
                          color: ApplicationColors.blue,
                          backgroundColor: ApplicationColors.lightGrey03,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          body: DefaultScrollView(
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
                        const SizedBox(height: 20)
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return RoundedButton(
                  isLoading: viewModel.isLoadingButton,
                  label: viewModel.labelButton,
                  onTap: viewModel.didTapNextFormStep,
                  isDisabled: viewModel.isDisabledButton,
                );
              },
            ),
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

  Widget _completedSteps() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
          colors: [
            AppColors.blue,
            AppColors.baseBlue03,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: AppColors.transparent,
          leading: IconButton(
            onPressed: viewModel.didTapPreviousFormStep,
            icon: SvgPicture.asset(
              Constants.icAngleLeftPath,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return GradientButton(
                flat: true,
                endColor: AppColors.green,
                flatColor: AppColors.green,
                startColor: AppColors.green,
                onPressed: viewModel.didTapNextGroupQuestion,
                borderRadius: BorderRadius.circular(32),
                child: Text(
                  'Vamos lá!',
                  style: AppFonts.golosTextSemiBold(16, AppColors.white),
                ),
              );
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.topRight,
                child: const SvgViewer(
                  assetPath: Constants.icCaveoLogoPath,
                ),
              ),
              const SizedBox(height: 44),
              const SvgViewer(
                assetPath: Constants.icCompletedPath,
              ),
              const SizedBox(height: 44),
              Text(
                viewModel.title,
                style: AppFonts.golosTextSemiBold(24, AppColors.white01),
              ),
              const SizedBox(height: 36),

              // RichText(
              //   text: const TextSpan(
              //     children: <TextSpan>[
              //       TextSpan(
              //         text: "You don't have the votes.\n",
              //         style: TextStyle(
              //           color: Colors.brown,
              //         ),
              //       ),
              //       TextSpan(
              //         text: "You don't have the votes!\n",
              //         style: TextStyle(color: Colors.red),
              //       ),
              //       TextSpan(
              //         text: "You're gonna need congressional approval and you don't have the votes!\n",
              //         style: TextStyle(color: Colors.green),
              //       ),
              //     ],
              //   ),
              // )

              Text(
                viewModel.description,
                style: AppFonts.golosTextRegular(16, AppColors.waterGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
