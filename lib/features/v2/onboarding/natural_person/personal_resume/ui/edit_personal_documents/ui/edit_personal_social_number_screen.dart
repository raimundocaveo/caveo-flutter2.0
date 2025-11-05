import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../domain/entities/personal_resume_model.dart';
import '../../../domain/validators/personal_resume_validator.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';

class EditPersonalSocialNumberScreen extends StatefulWidget {
  const EditPersonalSocialNumberScreen({super.key});

  @override
  State<EditPersonalSocialNumberScreen> createState() =>
      _EditPersonalSocialNumberScreenState();
}

class _EditPersonalSocialNumberScreenState
    extends State<EditPersonalSocialNumberScreen> {
  final TextEditingController _socialNumberController = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final cpfFormatter = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final socialNumber =
        _viewModel.personalResumeModel.personalResumeModelDocuments.cpf ?? '';

    _socialNumberController.value = TextEditingValue(
      text: socialNumber,
      selection: TextSelection.collapsed(
        offset: socialNumber.length,
      ),
    );
  }

  String? _validateUpdatedValue(
      PersonalResumeViewModel viewModel, String? cpf) {
    return PersonalResumeValidator().byField(
        viewModel.personalResumeModel.copyWith(
          personalResumeModelDocuments: PersonalResumeModelDocuments(
            rg: _viewModel.personalResumeModel.personalResumeModelDocuments.rg,
            cpf: cpf,
          ),
        ),
        'cpf')();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonalEditScaffoldWidget(
      title: 'CPF',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UnderlineTextInput(
              inputFormatters: [cpfFormatter],
              validator: (value) {
                final result = _validateUpdatedValue(viewModel, value);

                if (result != null) {
                  return result;
                }

                return null;
              },
              controller: _socialNumberController,
              hintText: 'CPF',
              helperText:
                  'Digite do mesmo jeito que está em seus documentos de identidade.',
              rightIcon: const Icon(Icons.close_outlined),
              onTapIcon: () {
                _socialNumberController.clear();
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
              _viewModel.updateSocialNumber(_socialNumberController.text);
              context.pop();
            }
          }),
    );
  }
}
