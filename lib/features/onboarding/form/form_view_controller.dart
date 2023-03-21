import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/storage_service.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../onboarding_factory.dart';
import 'form_view.dart';

enum FileSource { gallery, camera, documents }

abstract class FormProtocol extends FormViewModelProtocol {
  void Function(String message)? onTapCloseForm;
  void Function()? onTapSelectFile;
  void Function()? onTapPreviousForm;

  void formSetup();
  void selectFileSource(FileSource source);
}

class FormViewController<ViewModel extends FormProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const FormViewController({super.key, required this.viewModel});

  @override
  State<FormViewController> createState() => _FormViewControllerState();
}

class _FormViewControllerState extends State<FormViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.formSetup();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapCloseForm = (message) {
      final storage = Provider.of<StorageService>(context, listen: false);

      storage.setValue(key: 'document_collected', value: true);
      Navigator.pushReplacementNamed(context, OnboardingFactory.finishedRoute, arguments: message);
    };

    widget.viewModel.onTapSelectFile = () {
      showSourceFileDialog(onTapSource: (FileSource source) {
        widget.viewModel.selectFileSource(source);
      });
    };

    widget.viewModel.onTapPreviousForm = () {
      Navigator.pop(context);
    };
  }
}
