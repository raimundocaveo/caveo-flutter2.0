import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../models/fatura_model.dart';

class FaturaItemList extends StatelessWidget {
  final Fatura? fatura;
  final Function()? onPressed;

  const FaturaItemList({super.key, this.fatura, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58.0,
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 20),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(context),
              Expanded(
                child: _buildContent(context),
              ),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    return Container(
      width: 40.0,
      height: 40.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: fatura!.style.color.withOpacity(0.15),
      ),
      child: Center(
        child: Icon(
          fatura!.style.icon,
          size: 24.0,
          color: fatura!.style.color,
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(fatura!.client!.name!, context),
        const Spacer(),
        _buildSubtitle(fatura!.dataEmissaoFormatada, context),
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context, {TextStyle? textStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(
        label,
        overflow: TextOverflow.ellipsis,
        style: textStyle ?? AppFonts.golosTextSemiBold(16, AppColors.waterGrey03),
      ),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(subtitle, style: AppFonts.golosTextRegular(13, AppColors.lightGrey01)),
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildLabel(fatura!.valorServicosFormatado, context, textStyle: TextStyle(color: fatura!.style.color)),
        const Spacer(),
        _buildSubtitle(fatura!.formattedCountServicos, context)
      ],
    );
  }
}
