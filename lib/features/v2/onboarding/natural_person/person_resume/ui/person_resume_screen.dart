import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../ui/onboarding_button_widget.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/person_resume.viewmodel.dart';
import 'person_resume_box_widget.dart';
import 'person_resume_title_widget.dart';
import 'personal_data_list_widget.dart';

class PersonResumeScreen extends StatefulWidget {
  const PersonResumeScreen({super.key});

  @override
  State<PersonResumeScreen> createState() => _PersonResumeScreenState();
}

class _PersonResumeScreenState extends State<PersonResumeScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonResumeViewModel>();

    return Scaffold(
      backgroundColor: Tokens.colors.neutral.s50,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.neutral.s50,
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: RefreshIndicator(
          onRefresh: () => viewModel.resumeCommand.execute(),
          child: AnimatedBuilder(
            animation: viewModel.resumeCommand,
            builder: (context, child) {
              if (viewModel.resumeCommand.isRunning) {
                return const LoadingPlaceholder();
              }

              return ListView(
                children: [
                  Flex(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    direction: Axis.vertical,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Tokens.spacing.s16,
                        ),
                        child: Column(
                          children: [
                            const PersonResumeTitle(),
                            SizedBox(
                              height: Tokens.spacing.s24,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(children: [
                            const PersonalDocuments(),
                            const ComplementaryData(),
                            const ProfessionalSituation(),
                            SizedBox(
                              height: Tokens.spacing.s24,
                            ),
                            Container()
                          ]),
                        ),
                      )
                    ],
                  )
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        width: double.infinity,
        padding: EdgeInsets.zero,
        child: SafeArea(
          minimum: EdgeInsets.only(
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
            top: Tokens.spacing.s16,
            bottom: Tokens
                .spacing.s24, // Ajuste para garantir o espaçamento correto
          ),
          child: OnboardingButtonWidget(
            text: 'Continuar',
            variant: ButtonVariant.success,
            onPressed: () => {},
          ),
        ),
      ),
    );
  }
}

class ProfessionalSituation extends StatelessWidget {
  const ProfessionalSituation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Situação Profissional',
      data: [
        PersonalDataListWidget(
          subtitle: 'Cargo público',
          data: 'Não sou servidor público concursado',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'MEI (Microempreendedor Individual)',
          data: 'Não possuo MEI ativo',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'Sociedade empresarial',
          data: 'Não sou sócio em outras empresas',
          onTap: () {},
        )
      ],
    );
  }
}

class ComplementaryData extends StatelessWidget {
  const ComplementaryData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Dados complementares',
      data: [
        PersonalDataListWidget(
          subtitle: 'Data de nascimento',
          data: '29/10/1990',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'Estado civil',
          data: 'Solteiro(a)',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'Local de nascimento',
          data: 'São Paulo, SP',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'Nome da mãe',
          data: 'Maria Lourdes da Silva',
          onTap: () {},
        ),
      ],
    );
  }
}

class PersonalDocuments extends StatelessWidget {
  const PersonalDocuments({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PersonResumeBoxWidget(
      title: 'Documentos pessoais',
      data: [
        PersonalDataListWidget(
          subtitle: 'RG',
          data: '98.765.432-1',
          onTap: () {},
        ),
        SizedBox(height: Tokens.spacing.s16),
        PersonalDataListWidget(
          subtitle: 'CPF',
          data: '987.654.321-00',
          onTap: () {},
        )
      ],
    );
  }
}
