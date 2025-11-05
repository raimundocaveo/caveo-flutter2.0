import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';

import '../../../domain/validators/personal_resume_validator.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';

class EditComplementaryDataMotherNameScreen extends StatefulWidget {
  const EditComplementaryDataMotherNameScreen({super.key});

  @override
  State<EditComplementaryDataMotherNameScreen> createState() =>
      _EditComplementaryDataMotherNameScreenState();
}

class _EditComplementaryDataMotherNameScreenState
    extends State<EditComplementaryDataMotherNameScreen> {
  final TextEditingController _motherNameController = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final motherName = _viewModel.personalResumeModel
            .personalResumeModelComplementaryData.montherName ??
        '';

    _motherNameController.value = TextEditingValue(
      text: motherName,
      selection: TextSelection.collapsed(
        offset: motherName.length,
      ),
    );
  }

  String? _validateUpdatedValue(
      PersonalResumeViewModel viewModel, String? montherName) {
    return PersonalResumeValidator().byField(
        viewModel.personalResumeModel.copyWith(
          personalResumeModelComplementaryData: viewModel
              .personalResumeModel.personalResumeModelComplementaryData
              .copyWith(montherName: montherName),
        ),
        'montherName')();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonalEditScaffoldWidget(
      title: 'Nome da mãe',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UnderlineTextInput(
              validator: (value) {
                final result = _validateUpdatedValue(viewModel, value);

                if (result != null) {
                  return result;
                }

                return null;
              },
              controller: _motherNameController,
              hintText: 'Nome da mãe',
              helperText:
                  'Digite do mesmo jeito que está em seus documentos de identidade.',
              rightIcon: const Icon(Icons.close_outlined),
              onTapIcon: () {
                _motherNameController.clear();
                _formKey.currentState?.validate();
              },
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
      footer: ButtonWidget(
          text: 'Confirmar',
          onPressed: () {
            final isValid = _formKey.currentState?.validate() ?? false;

            if (isValid) {
              _viewModel.updateMotherName(_motherNameController.text);
              context.pop();
            }
          }),
    );
  }
}
