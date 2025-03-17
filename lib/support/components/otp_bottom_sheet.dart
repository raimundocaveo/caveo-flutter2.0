import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../extensions/widget_extension.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/svg_viewer.dart';
import 'custom_painter/rounded_bottom_path.dart';

class OTPBottomSheet extends StatefulWidget {
  final String title;
  final int inputLength;
  final double? height;
  final double? svgHeight;
  final String? iconPath;
  final bool hasDeleteButton;
  final bool hasResendButton;
  final bool isResending;
  final String? confirmButtonLabel;
  final String? cancelButtonLabel;
  final double buttonFontSize;
  final double titleFontSize;
  final double actionSpacingTop;
  final double actionSpacingBottom;
  final Future<void> Function(String code) onComplete;
  final void Function()? onTapCancelButton;
  final Future<void> Function()? onTapResendButton;

  const OTPBottomSheet({
    super.key,
    required this.title,
    this.height,
    required this.svgHeight,
    required this.inputLength,
    required this.onComplete,
    this.iconPath,
    this.confirmButtonLabel,
    this.cancelButtonLabel,
    this.hasDeleteButton = false,
    this.hasResendButton = false,
    this.isResending = false,
    required this.buttonFontSize,
    required this.titleFontSize,
    required this.actionSpacingTop,
    required this.actionSpacingBottom,
    this.onTapCancelButton,
    this.onTapResendButton,
  });

  @override
  OTPBottomSheetState createState() => OTPBottomSheetState();
}

class OTPBottomSheetState extends State<OTPBottomSheet> {
  final TextEditingController _controller = TextEditingController();
  bool isLoading = false;
  bool hasError = false;
  bool isResendLoading = false;

  String? errorMessage;

  Future<void> _checkInput() async {
    if (_controller.text.isNotEmpty) {
      if (hasError) {
        setState(() {
          hasError = false;
          errorMessage = null;
        });
      }
    }

    if (_controller.text.length == widget.inputLength) {
      setState(() {
        isLoading = true;
        hasError = false;
        errorMessage = null;
      });

      try {
        await widget.onComplete(_controller.text);
      } on Exception catch (e) {
        final errorResponseMessage = e.toString();

        if (errorResponseMessage == 'Exception: Código inválido') {
          setState(() {
            hasError = true;
            errorMessage = 'Código inválido, tente novamente';
            _controller.clear();
          });
        } else {
          setState(() {
            hasError = true;
            errorMessage = 'Erro ao validar código, tente novamente';
            _controller.clear();
          });
        }
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _handleResend() async {
    if (widget.onTapResendButton != null) {
      setState(() {
        isResendLoading = true;
      });

      try {
        await widget.onTapResendButton?.call();
      } finally {
        setState(() {
          isResendLoading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(_checkInput);
  }

  @override
  void dispose() {
    _controller.removeListener(_checkInput);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            color: ApplicationColors.lightGrey03,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _selectIconWidget(),
                const SizedBox(height: 20),
                Text(
                  widget.title,
                  style: AppFonts.golosTextRegular(
                      widget.titleFontSize, AppColors.darkGrey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: 48,
                            child: TextField(
                              controller: _controller,
                              keyboardType: TextInputType.number,
                              maxLength: widget.inputLength,
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '',
                                counterText: '',
                                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: hasError
                                        ? Colors.red
                                        : AppColors.baseGrayWithOpactity,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: hasError
                                        ? Colors.red
                                        : AppColors.baseGrayWithOpactity,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100),
                                  borderSide: BorderSide(
                                    color: hasError
                                        ? Colors.red
                                        : AppColors.baseGrayWithOpactity,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (hasError && errorMessage != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              errorMessage!,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                      ),
                      if (isLoading)
                        Positioned.fill(
                          child: Container(
                            color: Colors.white.withOpacity(0.7),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: RoundedButton(
                    label: 'Reenviar código',
                    onPressed: isResendLoading ? null : _handleResend,
                    loading: isResendLoading,
                    disabled: isResendLoading,
                  ).visibility(widget.hasResendButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectIconWidget() {
    if (widget.iconPath == null) return const SizedBox.shrink();

    return ClipPath(
      clipper: RoundedBottomPath(),
      child: Container(
        height: widget.svgHeight,
        width: double.maxFinite,
        color: ApplicationColors.white,
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: SvgViewer(assetPath: widget.iconPath ?? ''),
        ),
      ),
    );
  }
}
