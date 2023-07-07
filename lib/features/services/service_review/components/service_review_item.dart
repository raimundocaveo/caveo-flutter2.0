import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../../../support/extensions/string_validations.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/svg_viewer.dart';

class ServiceReviewItem extends StatelessWidget {
  final bool enabled;
  final String title;
  final String? iconPath;
  final String? content;
  final String? color;
  final IconData? iconData;
  final int? maxLines;
  final bool? isMoneyInput;

  final void Function()? onTap;
  final void Function(String text)? onChanged;

  const ServiceReviewItem({
    super.key,
    required this.title,
    required this.enabled,
    this.iconPath,
    this.iconData,
    this.content,
    this.color,
    this.maxLines,
    this.isMoneyInput,
    this.onTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (content.isNullOrEmpty() && color.isNullOrEmpty()) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 32),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            crossAxisAlignment: _rowAlignment,
            children: [
              _icon,
              const SizedBox(width: 20),
              SizedBox(
                width: constraints.maxWidth - 50,
                child: _content,
              )
            ],
          );
        },
      ),
    );
  }

  Widget get _icon {
    dynamic icon = iconData;
    if (icon != null) {
      return Icon(
        icon,
        size: 24,
        color: AppColors.blueHight,
      );
    }

    icon = iconPath;
    if (icon != null) {
      return SvgViewer(
        height: 24,
        assetPath: icon,
        colorFilter: const ColorFilter.mode(
          AppColors.baseBlue01,
          BlendMode.srcIn,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget get _content {
    final contentText = content;

    if (contentText == null) return _colorItem;

    if (enabled) return _editableTextField(contentText);

    return _textItem(contentText);
  }

  TextField _editableTextField(String text) {
    return TextField(
      maxLength: isMoneyInput.isTrue() ? 17 : null,
      onTap: onTap,
      readOnly: onTap != null,
      onChanged: onChanged,
      maxLines: maxLines,
      inputFormatters: _formatters,
      controller: TextEditingController(text: text),
      keyboardType: isMoneyInput == true ? TextInputType.number : null,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(28),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(28),
        ),
        label: Text(title, style: AppFonts.golosTextRegular(14, AppColors.grey)),
        labelStyle: AppFonts.golosTextMedium(16, AppColors.lightGrey02),
      ),
    );
  }

  Column _textItem(String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
        ),
        const SizedBox(height: 4),
        Text(
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          text,
          style: AppFonts.golosTextRegular(12, AppColors.grey),
        )
      ],
    );
  }

  Widget get _colorItem {
    final colorValue = color;

    if (colorValue == null) return const SizedBox.shrink();

    return InkWell(
      onTap: enabled ? onTap : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
          ),
          const SizedBox(height: 4),
          Container(
            width: 80,
            height: 30,
            decoration: BoxDecoration(
              color: Color(int.parse(colorValue)),
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
            ),
          )
        ],
      ),
    );
  }

  CrossAxisAlignment get _rowAlignment {
    final fieldSize = maxLines ?? 1;

    if (fieldSize > 1) return CrossAxisAlignment.start;

    return CrossAxisAlignment.center;
  }

  List<TextInputFormatter>? get _formatters {
    if (isMoneyInput.isTrue()) {
      return [
        FilteringTextInputFormatter.digitsOnly,
        CurrencyInputFormatter(),
      ];
    }
    return null;
  }
}
