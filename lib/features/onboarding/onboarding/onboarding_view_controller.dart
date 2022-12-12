import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/storage_service.dart';
import 'onboarding_view.dart';

abstract class OnboardingProtocol extends OnboardingViewModelProtocol {
  void Function()? onTapPreviousStep;
  void Function()? onSuccessDocumentDelivery;
}

class OnboardingViewController<ViewModel extends OnboardingProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const OnboardingViewController({super.key, required this.viewModel});

  @override
  State<OnboardingViewController> createState() => _OnboardingViewControllerState();
}

class _OnboardingViewControllerState extends State<OnboardingViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapPreviousStep = () {
      Navigator.pop<bool>(context, false);
    };

    widget.viewModel.onSuccessDocumentDelivery = () {
      final storage = Provider.of<StorageService>(context, listen: false);
      storage.setValue(key: 'document_collected', value: true);
      Navigator.pop<bool>(context, true);
    };
  }
}
