import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../ui/onboarding_header_widget.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';
import 'city_item_widget.dart';

class EditComplementaryDataLocalScreen extends StatefulWidget {
  const EditComplementaryDataLocalScreen({super.key});

  @override
  State<EditComplementaryDataLocalScreen> createState() =>
      _EditComplementaryDataLocalScreenState();
}

class _EditComplementaryDataLocalScreenState
    extends State<EditComplementaryDataLocalScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return Scaffold(
      appBar: OnboardingHeaderWidget(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.brand.s800,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: Form(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OutlineTextInput(
                  onChanged: (value) {
                    viewModel.citiesCommand.execute(value);
                  },
                  controller: _controller,
                  hintText: 'Buscar por cidade',
                  leftIcon: const Icon(Icons.search),
                  rightIcon: const Icon(Icons.close_sharp),
                  onTapIcon: () {
                    _controller.clear();
                  },
                ),
                SizedBox(
                  height: Tokens.spacing.s16,
                ),
                ListenableBuilder(
                  listenable: viewModel.citiesCommand,
                  builder: (context, child) {
                    if (viewModel.citiesCommand.isRunning) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: Tokens.spacing.s16,
                        ),
                        shrinkWrap: true,
                        itemCount: viewModel.supportedCities.length,
                        separatorBuilder: (_, index) => Divider(
                          height: 1,
                          color: Tokens.colors.neutral.s200,
                        ),
                        itemBuilder: (_, index) {
                          final city = viewModel.supportedCities[index];
                          return CitieItemWidget(
                            city: city,
                            isSelected: viewModel.selectedCity.value == city,
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.only(
          left: Tokens.spacing.s16,
          right: Tokens.spacing.s16,
          bottom: Tokens.spacing.s24,
        ),
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (context, child) {
            return ButtonWidget(
              text: 'Confirmar',
              onPressed: () {
                final selectedCity = viewModel.selectedCity.value;
                if (selectedCity == null) {
                  return;
                }

                viewModel.updateLocalBirth(
                  selectedCity.name,
                  selectedCity.state,
                );
                Navigator.of(context).pop();
              },
            );
          },
        ),
      ),
    );
  }
}
