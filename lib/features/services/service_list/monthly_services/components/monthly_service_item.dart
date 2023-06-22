import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../shared/models/servico_model.dart';
import '../../../../../shared/screens/forms/servico/servico_review.dart';
import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/constants.dart';

class MonthlyServiceItem extends StatelessWidget {
  final Servico service;
  const MonthlyServiceItem({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _goToDetails(context),
      child: Row(
        children: [
          _icon,
          const SizedBox(width: 20),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.dataFormatada,
                  style: AppFonts.golosTextSemiBold(14, AppColors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  _subtitle,
                  overflow: TextOverflow.ellipsis,
                  style: AppFonts.golosTextMedium(12, AppColors.lightGrey),
                ),
              ],
            ),
          ),
          const Icon(
            size: 32,
            Icons.chevron_right,
            color: AppColors.lightGrey,
          )
        ],
      ),
    );
  }

  Widget get _icon {
    if (service.status == Constants.invoiceStatusBilled) {
      return const Icon(Icons.check_circle, color: AppColors.green, size: 24);
    }
    return SvgPicture.asset(Constants.icClockFilledPath, height: 24);
  }

  String get _subtitle {
    final type = service.tipo?.description;
    final subtype = service.subtipo?.description;
    final client = service.cliente?.name;

    final subtitleInfo = [
      type,
      subtype,
      client,
    ].nonNulls;

    return subtitleInfo.join(' - ');
  }

  void _goToDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServicoReview(
          servico: service,
          enableEdit: true,
        ),
      ),
    );
  }
}
