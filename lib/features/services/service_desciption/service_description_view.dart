import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../invoice/components/description_tile.dart';
import '../components/suggestion/suggestion_item_view.dart';

abstract class ServiceDescriptionViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isButtonDisabled;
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
                          DescriptionTile(
                            title: viewModel.serviceDate,
                            iconPath: Constants.icDotPath,
                          ),
                          const SizedBox(height: 17),
                          DescriptionTile(
                            title: viewModel.clientName,
                            iconPath: Constants.icCompanyPath,
                          ),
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
                              style: AppFonts.golosTextMedium(14, AppColors.blueHight),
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
                      keyboardType: TextInputType.number,
                      onChanged: viewModel.updateDescription,
                      controller: viewModel.descriptionController,
                      style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                      decoration: InputDecoration(
                        hintText: l10n.serviceDescriptionWriteHereInputHint,
                        hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey04),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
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
                ),
                const SizedBox(height: 17),
                _suggestionAreawidget(l10n),
              ],
            );
          },
        ),
      ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return RoundedButton(
            flat: true,
            label: l10n.serviceDescriptionContinueInputTitle,
            flatColor: AppColors.green,
            disabled: viewModel.isButtonDisabled,
            onPressed: viewModel.didTapNextStep,
          );
        },
      ),
    );
  }

  Widget _suggestionAreawidget(Localization l10n) {
    if (viewModel.suggestionViewModels.isEmpty) {
      return Text(
        l10n.serviceDescriptionEmptyLabel,
        textAlign: TextAlign.center,
        style: AppFonts.golosTextMedium(14, AppColors.grey),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: viewModel.suggestionViewModels.map((viewModel) {
        return SuggestionItemView(viewModel: viewModel);
      }).toList(),
    );
  }
}
