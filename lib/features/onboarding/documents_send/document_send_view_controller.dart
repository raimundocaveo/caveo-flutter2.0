import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/myself_model.dart';
import '../models/form_arguments.dart';
import '../models/onboarding_form.dart';
import '../onboarding_factory.dart';
import 'document_send_view.dart';

abstract class DocumentSendProtocol extends DocumentSendViewModelProtocol {
  void Function(OnboardingForm form, Myself profile)? onTapForm;

  void getForm();
}

class DocumentSendViewController<ViewModel extends DocumentSendProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const DocumentSendViewController({super.key, required this.viewModel});

  @override
  State<DocumentSendViewController> createState() => _DocumentSendViewControllerState();
}

class _DocumentSendViewControllerState extends State<DocumentSendViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getForm();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return DocumentSendView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapForm = (form, profile) {
      final arguments = FormArguments(profile: profile, form: form);

      context.push(OnboardingFactory.formRoute, extra: arguments).whenComplete(() {
        widget.viewModel.getForm();
      });
    };
  }
}
