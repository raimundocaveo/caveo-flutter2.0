import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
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
      title: 'Serviço',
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
                    'Qual o serviço?',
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
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.lightBlue.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          viewModel.serviceType,
                          textAlign: TextAlign.center,
                          style: AppFonts.golosTextMedium(14, AppColors.baseBlue01),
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
                      'Insira uma descrição',
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      onChanged: viewModel.updateDescription,
                      controller: viewModel.descriptionController,
                      style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                      decoration: InputDecoration(
                        hintText: 'Escreva aqui',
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
                  'Favoritos:',
                  style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                ),
                const SizedBox(height: 17),
                _suggestionAreawidget(),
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
            label: 'Continuar',
            flatColor: AppColors.green,
            disabled: viewModel.isButtonDisabled,
            onPressed: viewModel.didTapNextStep,
          );
        },
      ),
    );
  }

  Widget _suggestionAreawidget() {
    if (viewModel.suggestionViewModels.isEmpty) {
      return Text(
        'Vazio',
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
