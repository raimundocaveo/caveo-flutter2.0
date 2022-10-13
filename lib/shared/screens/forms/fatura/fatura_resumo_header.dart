import 'package:flutter/material.dart';

import '../../../../support/styles/application_typography.dart';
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

    if (fatura.total! > 0) {
      sections.add(_buildValor(context));
    }

    sections.add(_buildInvoiceDate(context));

    return Column(
      children: sections,
    );
  }

  Widget _buildTitle(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;

    return Row(
      children: [
        Icon(
          CaveoIcons.clientes,
          color: textStyle!.color,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          fatura.client.name!,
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
    const textStyle = ApplicationTypography.label;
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
          Text(
            fatura.client.name!,
            style: textStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceDate(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;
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
            'Data de faturamento: ${DateFormatUtils.yMd(fatura.expectedDate)!}',
            style: textStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceDate(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.calendar,
            color: textStyle.color,
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            'Data de faturamento:${DateFormatUtils.dMMMY(fatura.expectedDate)}',
            style: textStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildValor(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;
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
