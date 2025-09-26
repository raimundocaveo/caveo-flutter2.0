import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class LoadingPage extends StatefulWidget {
  final Future<void> future;
  final VoidCallback onSuccess;
  final VoidCallback? onError;

  const LoadingPage({
    super.key,
    required this.future,
    required this.onSuccess,
    this.onError,
  });

  @override
  State<LoadingPage> createState() => _LoadingPage();
}

class _LoadingPage extends State<LoadingPage> {
  bool _isSuccess = false;
  bool _isError = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _runOperation();
  }

  Future<void> _runOperation() async {
    try {
      await widget.future;
      setState(() {
        _isSuccess = true;
        _isLoading = false;
      });
      await Future.delayed(const Duration(seconds: 1));
      widget.onSuccess();
    } on Exception catch (_) {
      setState(() {
        _isError = true;
        _isLoading = false;
      });
      await Future.delayed(const Duration(seconds: 1));
      widget.onError?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget icon;
    String message;

    if (_isLoading) {
      icon = const CircularProgressIndicator();
      message = 'Carregando...';
    } else if (_isSuccess) {
      icon = const Icon(Icons.check_circle, color: Colors.green, size: 48);
      message = 'Tudo certo!';
    } else if (_isError) {
      icon = const Icon(Icons.error, color: Colors.red, size: 48);
      message = 'Algo deu errado';
    } else {
      icon = const SizedBox.shrink();
      message = '';
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            SizedBox(height: Tokens.spacing.s16),
            Text(
              message,
              style: Tokens.typography.paragraph01Medium,
            ),
          ],
        ),
      ),
    );
  }
}
