import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../view_models/personal_resume.viewmodel.dart';
import '../personal_edit_scaffold.dart';

class EditProfessionalDataPartnerScreen extends StatefulWidget {
  const EditProfessionalDataPartnerScreen({super.key});

  @override
  State<EditProfessionalDataPartnerScreen> createState() =>
      _EditProfessionalDataPartnerScreenState();
}

class _EditProfessionalDataPartnerScreenState
    extends State<EditProfessionalDataPartnerScreen> {
  final TextEditingController _motherNameController = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    final isPartner = _viewModel
        .personalResumeModel.personalInformationProfessionalStatus.isPartner;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonalEditScaffoldWidget(
      title: 'Você já é sócio de alguma outra empresa no momento?',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ),
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: !viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.isPartner,
              text: 'Não sou sócio em outra empresa',
              onChanged: (value) {
                viewModel.updateIsPartner(false);
              },
            ),
            const SizedBox(
              height: 12,
            ),
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.isPartner,
              text: 'Sou sócio em outra(s) empresa(s)',
              onChanged: (value) {
                viewModel.updateIsPartner(true);
              },
            ),
          ],
        ),
      ),
      footer: ButtonWidget(
          text: 'Confirmar',
          onPressed: () {
            // _viewModel.updateIsPartner();
            Navigator.pop(context);
          }),
    );
  }
}
