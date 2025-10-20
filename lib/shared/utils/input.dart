import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';

class ClearableInput extends StatefulWidget {
  final String? hint;
  final FormFieldSetter<String>? onSaved;
  final int? maxLines;
  final FormFieldValidator<String>? validator;
  final bool? showLabel;
  final String labelText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int length;
  final bool showMaxLimit;
  final bool? enabled;
  final Function? onCleared;
  final BorderSide? borderSide;
  final String? initialValue;
  final Function(String value)? onChange;
  final List<TextInputFormatter>? inputFormatters;

  const ClearableInput({
    super.key,
    this.hint,
    this.length = 15,
    this.enabled,
    this.onSaved,
    this.showMaxLimit = false,
    this.showLabel = true,
    this.maxLines = 1,
    this.validator,
    this.onCleared,
    this.borderSide,
    this.keyboardType,
    this.inputFormatters,
    required this.labelText,
    this.controller,
    this.onChange,
    this.initialValue,
  });

  @override
  ClearableInputState createState() => ClearableInputState();
}

class ClearableInputState extends State<ClearableInput> {
  bool showCancel = false;

  IconButton? clearContent() {
    if (!showCancel) return null;

    return IconButton(
      icon: const Icon(
        size: 20,
        Icons.cancel,
        color: ApplicationColors.lightGrey,
      ),
      color: ApplicationColors.green,
      onPressed: () {
        setState(() => widget.controller?.clear());
        showCancel = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          initialValue: widget.initialValue,
          maxLines: widget.maxLines,
          maxLength: widget.showMaxLimit ? widget.length : null,
          enabled: widget.enabled,
          onSaved: widget.onSaved,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChange,
          validator: widget.validator,
          controller: widget.controller,
          style: AppFonts.golosTextRegular(18, AppColors.grey01),
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.lightGrey, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            border: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.grey, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.red, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.lightGrey, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.lightGrey, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            hintText: widget.hint,
            suffixIcon: clearContent(),
            labelStyle: AppFonts.golosTextMedium(16, AppColors.lightGrey02),
            labelText: (widget.showLabel ?? true) ? widget.labelText : null,
          ),
        ),
      ],
    );
  }
}

class PasswordInput extends StatefulWidget {
  final Function(String value)? onChange;
  final FormFieldValidator<String>? validator;
  final String hint;
  final TextInputType? keyboardType;
  final TextEditingController controller;

  const PasswordInput({
    super.key,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.validator,
    this.onChange,
  });

  @override
  PasswordInputState createState() => PasswordInputState();
}

class PasswordInputState extends State<PasswordInput> {
  bool cachePassword = true;

  String? _validator(dynamic value) {
    if (value == null || value.isEmpty) {
      return 'campo vazio';
    }
    return null;
  }

  IconButton handleShowPass() {
    return IconButton(
      icon: cachePassword
          ? const Icon(Icons.visibility_off, color: Colors.grey, size: 20)
          : const Icon(Icons.remove_red_eye, color: Color(0xff12b362), size: 20),
      color: const Color(0xff12b362),
      onPressed: () {
        setState(() => cachePassword = !cachePassword);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          onChanged: widget.onChange ?? (String string) {},
          onSaved: (widget.onChange != null) ? (value) => widget.onChange!(value ?? '') : null,
          validator: widget.validator ?? _validator,
          controller: widget.controller,
          style: AppFonts.golosTextRegular(18, AppColors.grey01),
          cursorColor: const Color(0xff18a865),
          obscureText: cachePassword,
          keyboardType: widget.keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
            suffixIcon: handleShowPass(),
            contentPadding: const EdgeInsets.only(top: 5),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff333333)),
            ),
            hintText: widget.hint,
            labelText: widget.hint,
          ),
        ),
      ],
    );
  }
}
