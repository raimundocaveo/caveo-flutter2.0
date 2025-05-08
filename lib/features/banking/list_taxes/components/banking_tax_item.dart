import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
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
        child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.baseDivider,
              width: 1,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.baseDivider,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: SvgIcon(
                      icon: widget.tax.status == BankingTaxStatus.paid ? const SvgIconData(Constants.icCheck) : const SvgIconData(Constants.icDocumentSingle),
                      size: 24,
                      color: _renderStatusColor(),
                    ),
                  ),
                ),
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
                          '${widget.tax.category.toUpperCase()} - ${getMonthString(widget.tax.month)} ${widget.tax.year}',
                          style: AppFonts.golosTextMedium(
                              14, AppColors.baseGrayTitle),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _renderDescriptionText(),
                          style: widget.tax.status == BankingTaxStatus.expired ? AppFonts.golosTextRegular(12, AppColors.error) : AppFonts.golosTextRegular(12, AppColors.baseGrayTitle),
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
    )
    );
  }

  String _renderDescriptionText() {
    switch (widget.tax.status) {
      case BankingTaxStatus.paid:
        return 'Pago em ${widget.tax.paymentDate != null ? DateFormat('dd/MM/yyyy').format(widget.tax.paymentDate!) : ''}';
      case BankingTaxStatus.pending:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      case BankingTaxStatus.expired:
        return 'Venceu em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      default:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
    }
  }

  Widget _renderRight() {
    return Padding(
      padding: const EdgeInsets.only(right: 0),
      child: Row(
        children: [
          Text(
            widget.tax.value.toDouble().toMoney(),
            style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
          ),
          const SizedBox(width: 4),
          const Padding(
            padding: EdgeInsets.only(left: 12),
            child: SvgIcon(
              icon: SvgIconData(Constants.icAngleRight),
              size: 12,
              color: AppColors.baseGrayWithOpactity,
            ),
          ),
        ],
      ),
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
        return AppColors.error;
      default:
        return AppColors.green;
    }
  }
}
