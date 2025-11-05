import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../../../../support/extensions/date_time_formatter.dart';
import '../../../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../../../support/utils/constants.dart';
import '../../../domain/validators/personal_resume_validator.dart';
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
  final TextEditingController _controller = TextEditingController();
  late PersonalResumeViewModel _viewModel;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);

    _controller.value = TextEditingValue(
      text: _getDate().toFormattedString(
        DateFormatType.shortDisplay,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  DateTime _getDate() {
    final birthOfdate = _viewModel.birthDate;
    if (birthOfdate == null) return DateTime.now();
    try {
      return DateTime.parse(birthOfdate.split('/').reversed.join('-'));
    } on Exception {
      return DateTime.now();
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    try {
      final picked = await showDatePicker(
        context: context,
        initialDate: _getDate(),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
      if (picked != null) {
        _controller.value = TextEditingValue(
          text: picked.toFormattedString(DateFormatType.shortDisplay),
        );
        _controller.text =
            picked.toFormattedString(DateFormatType.shortDisplay);
      }
    } on Exception {
      if (!context.mounted) return;
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao abrir o calendário',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
      );
    }
  }

  String? _validateUpdatedValue(
      PersonalResumeViewModel viewModel, String? birthOfdate) {
    return PersonalResumeValidator().byField(
        viewModel.personalResumeModel.copyWith(
          personalResumeModelComplementaryData: viewModel
              .personalResumeModel.personalResumeModelComplementaryData
              .copyWith(birthOfDate: birthOfdate),
        ),
        'birthOfDate')();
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
            UnderlineTextInput(
              validator: (value) {
                final result = _validateUpdatedValue(viewModel, value);

                if (result != null) {
                  return result;
                }

                return null;
              },
              readonly: true,
              controller: _controller,
              onTap: () => _selectDate(context),
            )
          ],
        ),
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        onPressed: () {
          final isValid = _formKey.currentState?.validate() ?? false;

          if (isValid) {
            _viewModel.updateBirthDate(_controller.text);
            context.pop();
          }
        },
      ),
    );
  }
}
