import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';

class EditComplementaryDataDateOfBirthScreen extends StatefulWidget {
  const EditComplementaryDataDateOfBirthScreen({super.key});

  @override
  State<EditComplementaryDataDateOfBirthScreen> createState() =>
      _EditComplementaryDataDateOfBirthScreenState();
}

class _EditComplementaryDataDateOfBirthScreenState
    extends State<EditComplementaryDataDateOfBirthScreen> {
  final TextEditingController _rgController = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final rg = _viewModel.personalResumeModel
            .personalResumeModelComplementaryData.birthOfDate ??
        '';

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
      title: 'Data de nascimento',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ),
            UnderlineTextInput()
          ],
        ),
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        onPressed: () {},
      ),
    );
  }
}
