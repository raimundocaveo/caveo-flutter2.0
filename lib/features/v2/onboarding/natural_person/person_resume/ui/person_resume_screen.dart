import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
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
      appBar: const OnboardingHeaderWidget(),
      body: RefreshIndicator(
        onRefresh: () => viewModel.resumeCommand.execute(),
        child: AnimatedBuilder(
          animation: viewModel.resumeCommand,
          builder: (context, child) {
            if (viewModel.resumeCommand.isRunning) {
              return const LoadingPlaceholder();
            }

            return ListView(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
              children: [
                Flex(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  direction: Axis.vertical,
                  children: [
                    const PersonResumeTitle(),
                    SizedBox(height: Tokens.spacing.s24),
                    PersonResumeBoxWidget(
                      title: 'Documentos pessoais',
                      data: [
                        PersonalDataListWidget(
                            subtitle: 'RG', data: '1', onTap: () {})
                      ],
                    )
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
