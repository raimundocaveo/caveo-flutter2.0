import 'package:flutter/material.dart';

import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/localize.dart';
import 'letsbank_verification_view.dart';

abstract class LetsbankVerificationProtocol extends LetsbankVerificationViewModelProtocol {
  void Function()? onTapConfirm;
  void Function()? onSuccessPayment;
}

class LetsbankVerificationViewController<ViewModel extends LetsbankVerificationProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const LetsbankVerificationViewController({super.key, required this.viewModel});

  @override
  State<LetsbankVerificationViewController> createState() => _LetsbankVerificationViewControllerState();
}

class _LetsbankVerificationViewControllerState extends State<LetsbankVerificationViewController> {
  final bool _isLoading = false;

  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const LoadingPlaceholder(isWithScaffold: true);
    }

    return LetsbankVerificationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapConfirm = () {
      // if (mounted) setState(() => _isLoading = true);
    };

    widget.viewModel.onSuccessPayment = () {};
  }
}
