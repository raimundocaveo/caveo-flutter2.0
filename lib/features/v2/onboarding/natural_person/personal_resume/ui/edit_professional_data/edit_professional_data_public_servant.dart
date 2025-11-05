import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../view_models/personal_resume.viewmodel.dart';
import '../personal_edit_scaffold.dart';

class EditProfessionalPublicServantScreen extends StatefulWidget {
  const EditProfessionalPublicServantScreen({super.key});

  @override
  State<EditProfessionalPublicServantScreen> createState() =>
      _EditProfessionalPublicServantScreenState();
}

class _EditProfessionalPublicServantScreenState
    extends State<EditProfessionalPublicServantScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonalEditScaffoldWidget(
      title: 'É servidor público concursado?',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: !viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.isPublicServant,
              text: 'Não sou servidor público concursado',
              onChanged: (value) {
                viewModel.updateIsPublicServant(false);
              },
            ),
            const SizedBox(
              height: 12,
            ),
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.isPublicServant,
              text: 'Sou servidor público concursado',
              onChanged: (value) {
                viewModel.updateIsPublicServant(true);
              },
            ),
          ],
        ),
      ),
      footer: ButtonWidget(
          text: 'Confirmar',
          onPressed: () {
            context.pop();
          }),
    );
  }
}
