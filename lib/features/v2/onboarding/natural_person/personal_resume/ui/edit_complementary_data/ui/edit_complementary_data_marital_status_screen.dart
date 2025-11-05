import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../domain/entities/personal_resume_model.dart';
import '../../../view_models/personal_resume.viewmodel.dart';
import '../../personal_edit_scaffold.dart';
import 'marital_status_list_widget.dart';
import 'married_status_type_list_widget.dart';

class EditComplementaryMaritalStatusScreen extends StatefulWidget {
  const EditComplementaryMaritalStatusScreen({super.key});

  @override
  State<EditComplementaryMaritalStatusScreen> createState() =>
      _EditComplementaryMaritalStatusScreenState();
}

class _EditComplementaryMaritalStatusScreenState
    extends State<EditComplementaryMaritalStatusScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return PersonalEditScaffoldWidget(
      title: 'Qual seu estado civil?',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MaritalStatusListWidget(viewModel: viewModel),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: viewModel.maritalStatus != MaritalStatus.married
                  ? const SizedBox.shrink()
                  : const _MarriedStatus(),
            )
          ],
        ),
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        isDisabled: viewModel.maritalStatus == MaritalStatus.married &&
            viewModel.marriedStatus == null,
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}

class _MarriedStatus extends StatelessWidget {
  const _MarriedStatus();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Tokens.spacing.s24,
        ),
        Text(
          'Selecione seu regime matrimonial de bens',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s600,
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        const MarriedStatusTypeListWidget(),
      ],
    );
  }
}
