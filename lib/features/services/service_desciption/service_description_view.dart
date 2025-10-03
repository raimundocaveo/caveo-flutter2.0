import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/suggestion/suggestion_item_view.dart';

abstract class ServiceDescriptionViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isButtonDisabled;
  bool get hasSuggestionChip;
  bool get hasNotSuggestionChip;
  String get serviceDate;
  String get clientName;
  String get serviceType;
  TextEditingController get descriptionController;
  List<SuggestionItemViewModelProtocol> get suggestionViewModels;

  void didTapNextStep();
  void updateDescription(String? description);
}

class ServiceDescriptionView extends StatelessWidget {
  final ServiceDescriptionViewModelProtocol viewModel;

  const ServiceDescriptionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.serviceDescriptionServiceTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) {
              return const LoadingPlaceholder();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    l10n.serviceDescriptionWichServiceLabel,
                    style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          // DescriptionTile(
                          //   title: viewModel.serviceDate,
                          //   iconPath: Constants.icDotPath,
                          // ),
                          // const SizedBox(height: 17),
                          // DescriptionTile(
                          //   title: viewModel.clientName,
                          //   iconPath: Constants.icCompanyPath,
                          // ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.lightBlue.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              TipoIcons.icon[viewModel.serviceType],
                              size: 16,
                              color: AppColors.blueHight,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              viewModel.serviceType,
                              style: AppFonts.golosTextMedium(
                                  14, AppColors.blueHight),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.serviceDescriptionInformDescriptionLabel,
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      onChanged: viewModel.updateDescription,
                      controller: viewModel.descriptionController,
                      style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                      decoration: InputDecoration(
                        hintText: l10n.serviceDescriptionWriteHereInputHint,
                        hintStyle: AppFonts.golosTextRegular(
                            14, AppColors.lightGrey04),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.lightGrey04.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.blueHight.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.serviceDescriptionFavoritesLabel,
                  style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                ).visibility(viewModel.hasNotSuggestionChip),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: SafeArea(child: _suggestionChipWidget(l10n)),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            );
          },
        ),
      ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return RoundedButton(
            label: l10n.serviceDescriptionContinueInputTitle,
            disabled: viewModel.isButtonDisabled,
            onPressed: viewModel.didTapNextStep,
          );
        },
      ),
    );
  }

  Widget _suggestionChipWidget(Localization l10n) {
    if (viewModel.hasSuggestionChip) {
      return const SizedBox.shrink();
    }

    return ShaderMask(
      shaderCallback: (Rect rect) {
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.white,
            AppColors.transparent,
            AppColors.transparent,
            AppColors.white,
          ],
          stops: [0.0, 0.1, 0.96, 1],
        ).createShader(rect);
      },
      blendMode: BlendMode.dstOut,
      child: DefaultScrollView(
        padding: const EdgeInsets.only(top: 24, bottom: 20),
        child: Wrap(
          spacing: 12,
          runSpacing: 8,
          children: viewModel.suggestionViewModels.map((viewModel) {
            return SuggestionItemView(viewModel: viewModel);
          }).toList(),
        ),
      ),
    );
  }
}
