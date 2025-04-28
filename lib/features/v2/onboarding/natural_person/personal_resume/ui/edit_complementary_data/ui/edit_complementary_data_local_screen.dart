import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';

class EditComplementaryDataLocalScreen extends StatefulWidget {
  const EditComplementaryDataLocalScreen({super.key});

  @override
  State<EditComplementaryDataLocalScreen> createState() =>
      _EditComplementaryDataLocalScreenState();
}

class _EditComplementaryDataLocalScreenState
    extends State<EditComplementaryDataLocalScreen> {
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
                hintText: 'Buscar por cidade',
                leftIcon: const Icon(Icons.search),
                rightIcon: const Icon(Icons.close_sharp),
                onTapIcon: () {},
              ),
            ],
          ),
        ),
        footer: ListenableBuilder(
          listenable: viewModel,
          builder: (context, child) {
            return ButtonWidget(
              text: 'Confirmar',
              onPressed: () {
                Navigator.of(context).pop();
              },
            );
          },
        ));
  }
}
