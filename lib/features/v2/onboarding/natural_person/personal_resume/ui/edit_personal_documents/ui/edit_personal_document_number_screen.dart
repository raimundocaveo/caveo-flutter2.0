import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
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

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final rg = _viewModel.personalResumeModel.personalResumeModelDocuments.rg;

    _rgController.value = TextEditingValue(
      text: rg ?? '',
      selection: TextSelection.collapsed(offset: rg?.length ?? 0),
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
              validator: viewModel.validator.byField(
                viewModel.personalResumeModel,
                'rg',
              ),
              controller: _rgController,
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
            _viewModel.updateRg(
              _rgController.text,
            );

            final validator = viewModel.validator
                .byField(viewModel.personalResumeModel, 'rg');

            if (validator() != null) {
              _formKey.currentState?.validate();
              return;
            }
            Navigator.pop(context);
          }),
    );
  }
}
