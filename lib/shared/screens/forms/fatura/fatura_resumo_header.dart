import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/fatura_model.dart';
import '../../../utils/date_format_utils.dart';

class FaturaResumoHeader extends StatelessWidget {
  final Fatura fatura;
  final Widget? child;

  const FaturaResumoHeader({super.key, required this.fatura, this.child});

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[];

    if (child != null) {
      sections.add(child!);
    }
    sections.add(_buildCliente(context));

    if (fatura.total != null) {
      if (fatura.total! > 0) {
        sections.add(_buildValor(context));
      }
    }

    if (fatura.expectedDate != null) {
      sections.add(_buildInvoiceDate(context));
    }

    return Column(
      children: sections,
    );
  }

  Widget _buildTitle(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodySmall;

    return Row(
      children: [
        Icon(
          CaveoIcons.clientes,
          color: textStyle!.color,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          fatura.client!.name!,
          style: textStyle,
        ),
        const Spacer(),
        Text(
          'Serviços ${fatura.servicosLength}',
          style: textStyle,
        ),
      ],
    );
  }

  Widget _buildCliente(BuildContext context) {
    final textStyle = AppFonts.golosTextRegular(13, AppColors.lightGrey01);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.clientes,
            color: textStyle.color,
            size: 18,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              fatura.client!.name!,
              overflow: TextOverflow.ellipsis,
              style: textStyle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceDate(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.calendar,
            color: textStyle!.color,
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            'Data de faturamento: ${DateFormatUtils.yMd(fatura.expectedDate!)!}',
            style: textStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildValor(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.money,
            color: textStyle!.color,
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            fatura.valorServicosFormatado,
            style: textStyle,
          ),
        ],
      ),
    );
  }
}
