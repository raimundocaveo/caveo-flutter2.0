import 'package:flutter/material.dart';

import '../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../support/components/default_scroll_view.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/svg_viewer.dart';
import 'components/nps_info_view.dart';
import 'components/request_button.dart';

abstract class NpsProtocol with ChangeNotifier {
  double get npsValue;

  String get npsErrorText;

  bool get isLoading;
  bool get hasNotAnswered;
  bool get isNotFirstPage;

  PageController? get pageScrollController;

  void didTapBack();
  void didTapSend();
  void didTapAccept();
  void didTapRefuse();

  void onNpsChanged(double value);
  void onCommentChanged(String comment);

  VoidCallback? onBackStack;
  VoidCallback? onSuccess;
  void Function(String error)? onFailure;
}

class NpsView extends StatefulWidget {
  final NpsProtocol viewModel;

  const NpsView({super.key, required this.viewModel});

  @override
  State<NpsView> createState() => _NpsViewState();
}

class _NpsViewState extends State<NpsView> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        widget.viewModel.didTapBack();
      },
      child: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (_, _) {
          return Scaffold(
            backgroundColor: AppColors.lightGrey03,
            appBar: AppBar(
              centerTitle: true,
              surfaceTintColor: AppColors.transparent,
              title: Text(
                l10n.npsEvaluateLabel,
                style: AppFonts.golosTextMedium(16, AppColors.black),
              ),
              leading: widget.viewModel.isNotFirstPage
                  ? GestureDetector(
                      onTap: widget.viewModel.didTapBack,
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
                    )
                  : const SizedBox.shrink(),
            ),
            body: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: widget.viewModel.pageScrollController,
              children: [
                NpsInfoView(
                  didTapAccept: widget.viewModel.didTapAccept,
                  didTapRefuse: _showConfirmRefuseDialog,
                  isLoading: widget.viewModel.isLoading,
                ),
                DefaultScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipPath(
                        clipper: RoundedBottomPath(),
                        child: Container(
                          height: 304,
                          color: AppColors.white,
                          padding: const EdgeInsets.all(16),
                          child: const SvgViewer(
                            assetPath: Constants.imgEvaluatePath,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.npsNpsDescriptionLabel,
                              style: AppFonts.golosTextRegular(
                                15,
                                AppColors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Slider(
                              max: 10,
                              divisions: 10,
                              activeColor: AppColors.blueHight,
                              inactiveColor: AppColors.lightGrey80,
                              value: widget.viewModel.npsValue,
                              onChanged: widget.viewModel.onNpsChanged,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  11,
                                  (index) => Text('$index'),
                                ),
                              ),
                            ),
                            Visibility(
                              visible: widget.viewModel.npsErrorText.isNotEmpty,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 16,
                                  left: 16,
                                ),
                                child: Text(
                                  widget.viewModel.npsErrorText,
                                  style: AppFonts.golosTextRegular(
                                    15,
                                    AppColors.red,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Divider(color: AppColors.lightGrey80),
                            const SizedBox(height: 16),
                            Text(
                              l10n.npsCommentDescriptionLabel,
                              style: AppFonts.golosTextRegular(
                                15,
                                AppColors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              maxLines: 3,
                              onChanged: widget.viewModel.onCommentChanged,
                              decoration: InputDecoration(
                                hintText: l10n.npsCommentInputHint,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 20,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppColors.grey,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppColors.lightGrey,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppColors.blueHight,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            RequestButton(
                              label: l10n.npsSendInputLabel,
                              onPressed: widget.viewModel.didTapSend,
                              isLoading: widget.viewModel.isLoading,
                              backgroundColor: widget.viewModel.hasNotAnswered
                                  ? AppColors.grey03
                                  : AppColors.blue,
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onFailure = (error) {
      showDefaultBottomSheet(
        context: context,
        height: 440,
        message: error,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icErrorInvoicingPath,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onSuccess = () {
      showDefaultBottomSheet(
        context: context,
        height: 328,
        title: l10n.alertNpsSuccessTitleLabel,
        iconPath: Constants.icSuccessInvoicingPath,
        onTapConfirmButton: () {
          Navigator.pop(context);
          Navigator.pop(context);
        },
      );
    };

    widget.viewModel.onBackStack = () => Navigator.pop(context);
  }

  void _showConfirmRefuseDialog() {
    final l10n = Localize.instance.l10n;

    showDefaultBottomSheet(
      context: context,
      height: 480,
      svgHeight: 216,
      hasDeleteButton: true,
      iconPath: Constants.imgHandPhonePath,
      title: l10n.alertNpsConfirmRefuseTitleLabel,
      message: l10n.alertNpsConfirmRefuseDescriptionLabel,
      confirmButtonLabel: l10n.alertNpsRefuseEvaluateInputTitle,
      cancelButtonLabel: l10n.comeBackLabel,
      onTapConfirmButton: () {
        Navigator.of(context).pop();
        widget.viewModel.didTapRefuse();
      },
      onTapCancelButton: () {
        Navigator.of(context).pop();
      },
    );
  }
}
