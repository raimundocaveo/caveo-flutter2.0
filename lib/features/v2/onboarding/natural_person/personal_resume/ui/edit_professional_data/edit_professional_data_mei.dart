import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../view_models/personal_resume.viewmodel.dart';
import '../personal_edit_scaffold.dart';

class EditProfessionalDataMEIScreen extends StatefulWidget {
  const EditProfessionalDataMEIScreen({super.key});

  @override
  State<EditProfessionalDataMEIScreen> createState() =>
      _EditProfessionalDataMEIScreenState();
}

class _EditProfessionalDataMEIScreenState
    extends State<EditProfessionalDataMEIScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return PersonalEditScaffoldWidget(
      title: 'Você possui MEI ativo no momento?',
      description:
          'O Microempreendedor Individual (MEI) é um modelo simplificado de empresa para autônomos',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: !viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.hasMEI,
              text: 'Não possuo MEI ativo',
              onChanged: (value) {
                viewModel.updateHasMEI(false);
              },
            ),
            const SizedBox(
              height: 12,
            ),
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: viewModel.personalResumeModel
                  .personalInformationProfessionalStatus.hasMEI,
              text: 'Possuo MEI ativo',
              onChanged: (value) {
                viewModel.updateHasMEI(true);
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
