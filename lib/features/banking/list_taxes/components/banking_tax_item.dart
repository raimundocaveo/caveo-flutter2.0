import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../models/taxes.dart';

class BankingTaxItem extends StatefulWidget {
  final BankingTaxes tax;
  final void Function(int taxId)? onPressed;

  const BankingTaxItem({
    super.key,
    required this.tax,
    this.onPressed,
  });

  @override
  _BankingTaxItemState createState() => _BankingTaxItemState();
}

class _BankingTaxItemState extends State<BankingTaxItem> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (widget.tax?.id != null) {
            widget.onPressed?.call(widget.tax.id);
            return;
          }

          showDefaultBottomSheet(
            title: 'Erro ao buscar detalhes do imposto',
            iconPath: Constants.icRedClosePath,
            message:
                'Ocorreu um erro ao tentar buscar os detalhes do imposto. Por favor, tente novamente.',
            cancelButtonLabel: 'Fechar',
            onTapCancelButton: Navigator.of(context).pop,
            height: 350,
          );
        },
        splashColor: _renderStatusColor().withOpacity(0.1),
        highlightColor: _renderStatusColor().withOpacity(0.05),
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
          child: Row(
            children: [
              Container(
                width: 1,
                height: 35,
                margin: const EdgeInsets.only(right: 8.0),
                decoration: BoxDecoration(
                  color: _renderStatusColor(),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.tax.category.toUpperCase(),
                          style: AppFonts.golosTextMedium(
                              14, AppColors.baseGrayTitle),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _renderDescriptionText(),
                          style: AppFonts.golosTextRegular(
                              12, AppColors.baseGrayTitle),
                        ),
                      ],
                    ),
                    const Spacer(),
                    _renderRight(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _renderDescriptionText() {
    switch (widget.tax.status) {
      case BankingTaxStatus.paid:
        return 'Pago em ${widget.tax.paymentDate != null ? DateFormat('dd/MM/yyyy').format(widget.tax.paymentDate!) : ''}';
      case BankingTaxStatus.pending:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      case BankingTaxStatus.expired:
        return 'Vencido em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      default:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
    }
  }

  Widget _renderRight() {
    if (widget.tax.status == BankingTaxStatus.expired) {
      return const SizedBox();
    }

    return Text(
      widget.tax.value.toDouble().toMoney(),
      style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
    );
  }

  Color _renderStatusColor() {
    switch (widget.tax.status) {
      case BankingTaxStatus.paid:
        return AppColors.green;
      case BankingTaxStatus.pending:
      case BankingTaxStatus.waiting:
        return AppColors.blueHight;
      case BankingTaxStatus.expired:
        return AppColors.red;
      default:
        return AppColors.green;
    }
  }
}
