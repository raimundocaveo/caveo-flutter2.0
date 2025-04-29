import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../domain/entities/personal_resume_model.dart';
import '../../../domain/validators/personal_resume_validator.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';

class EditPersonalDocumentNumberScreen extends StatefulWidget {
  const EditPersonalDocumentNumberScreen({super.key});

  @override
  State<EditPersonalDocumentNumberScreen> createState() =>
      _EditPersonalDocumentNumberScreenState();
}

class _EditPersonalDocumentNumberScreenState
    extends State<EditPersonalDocumentNumberScreen> {
  final TextEditingController _rgController = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final rgFormatter = MaskTextInputFormatter(
    mask: '##.###.###-#',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final rg =
        _viewModel.personalResumeModel.personalResumeModelDocuments.rg ?? '';

    _rgController.value = TextEditingValue(
      text: rg,
      selection: TextSelection.collapsed(offset: rg.length),
    );
  }

  @override
  void dispose() {
    _rgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return PersonalEditScaffoldWidget(
      title: 'Documento de identificação (RG)',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UnderlineTextInput(
              inputFormatters: [rgFormatter],
              validator: (value) {
                final result = _validateUpdatedValue(viewModel, value);

                if (result != null) {
                  return result;
                }

                return null;
              },
              controller: _rgController,
              onChanged: (value) {
                _rgController.value = TextEditingValue(
                  text: value,
                  selection: TextSelection.collapsed(offset: value.length),
                );
              },
              hintText: 'RG',
              helperText:
                  'Digite do mesmo jeito que está em seus documentos de identidade.',
              rightIcon: const Icon(Icons.close_outlined),
              onTapIcon: () {
                _rgController.clear();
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
            _viewModel.updateRg(_rgController.text);
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  String? _validateUpdatedValue(
      PersonalResumeViewModel viewModel, String? rgValue) {
    return PersonalResumeValidator().byField(
        viewModel.personalResumeModel.copyWith(
          personalResumeModelDocuments: PersonalResumeModelDocuments(
            rg: rgValue,
            cpf:
                _viewModel.personalResumeModel.personalResumeModelDocuments.cpf,
          ),
        ),
        'rg')();
  }
}
