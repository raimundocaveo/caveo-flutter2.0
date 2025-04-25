import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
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

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final socialNumber =
        _viewModel.personalResumeModel.personalResumeModelDocuments.cpf;

    _socialNumberController.value = TextEditingValue(
      text: socialNumber ?? '',
      selection: TextSelection.collapsed(offset: socialNumber?.length ?? 0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PersonalEditScaffoldWidget(
      title: 'CPF',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UnderlineTextInput(
              controller: _socialNumberController,
              hintText: 'CPF',
              helperText:
                  'Digite do mesmo jeito que está em seus documentos de identidade.',
              rightIcon: const Icon(Icons.close_outlined),
              onTapIcon: () {},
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
            if (_formKey.currentState?.validate() ?? false) {
              _viewModel.updateSocialNumber(_socialNumberController.text);
              Navigator.pop(context);
            }
          }),
    );
  }
}
