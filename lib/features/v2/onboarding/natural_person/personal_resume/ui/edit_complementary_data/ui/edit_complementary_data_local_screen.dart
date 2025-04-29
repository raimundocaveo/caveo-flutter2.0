import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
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
    return PersonalEditScaffoldWidget(
        title: 'Local de nascimento',
        body: Form(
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

                    return Column(
                      children: List.generate(
                        viewModel.supportedCities.length,
                        (index) {
                          final city = viewModel.supportedCities[index];
                          return ValueListenableBuilder(
                            valueListenable: viewModel.selectedCity,
                            builder: (context, value, child) {
                              return CitieItemWidget(
                                city: city,
                                isSelected:
                                    viewModel.selectedCity.value == city,
                              );
                            },
                          );
                        },
                      ),
                    );
                  })
            ],
          ),
        ),
        footer: ListenableBuilder(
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
        ));
  }
}
