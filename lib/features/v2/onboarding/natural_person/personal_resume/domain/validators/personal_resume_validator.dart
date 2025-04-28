import 'package:lucid_validation/lucid_validation.dart';

import '../entities/personal_resume_model.dart';

class PersonalResumeValidator extends LucidValidator<PersonalResumeModel> {
  PersonalResumeValidator() {
    ruleFor((resume) => resume.personalResumeModelDocuments.rg, key: 'rg')
        .notEmpty(message: 'O RG é obrigatório.')
        .must(
          (rg) =>
              rg != null &&
              RegExp(r'^\d{2}\.\d{3}\.\d{3}-[0-9Xx]$').hasMatch(rg),
          'RG inválido',
          'rg',
        );

    ruleFor((resume) => resume.personalResumeModelDocuments.cpf, key: 'cpf')
        .notEmpty(
          message: 'O CPF é obrigatório.',
        )
        .validCPF(
          message: 'CPF inválido',
        );

    ruleFor((resume) => resume.personalResumeModelComplementaryData.birthOfDate,
            key: 'birthOfDate')
        .must(
          (birthOfDate) => birthOfDate != null,
          'Data de nascimento inválida',
          'birthOfDate',
        )
        .notEmpty(
          message: 'Data de nascimento obrigatória.',
        );

    ruleFor(
      (resume) => resume.personalResumeModelComplementaryData.montherName,
      key: 'montherName',
    )
        .notEmpty(
          message: 'Obrigatório.',
        )
        .must(
          (name) => name?.trim().isNotEmpty ?? false,
          'Obrigatório',
          'montherName',
        );
  }
}
