import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class TipoButton extends StatelessWidget {
  final String? descricao;
  final IconData icon;
  final Function()? onPressed;

  const TipoButton({
    super.key,
    this.descricao,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return _buildTipoButton(descricao!, icon, context);
  }

  Container _buildTipoButton(String descricao, IconData icon, BuildContext context) {
    return Container(
      height: 72.0,
      margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: () {
          onPressed!();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(icon, context),
              _buildDescription(descricao, context),
              const Spacer(),
              const Icon(
                Icons.chevron_right,
                size: 24.0,
                color: Colors.black26,
              )
            ],
          ),
        ),
      ),
    );
  }

  Padding _buildDescription(String descricao, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(descricao, style: AppFonts.golosTextSemiBold(16, AppColors.waterGrey03)),
    );
  }

  Container _buildIcon(IconData icon, BuildContext context) {
    return Container(
      width: 52.0,
      height: 52.0,
      decoration: BoxDecoration(color: const Color(0xffE9EEF6), borderRadius: BorderRadius.circular(8.0)),
      child: Icon(
        icon,
        size: 26.0,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
