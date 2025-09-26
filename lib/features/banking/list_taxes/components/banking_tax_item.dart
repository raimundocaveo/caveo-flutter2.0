import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import 'package:intl/intl.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../models/taxes.dart';

class BankingTaxItem extends StatelessWidget {
  final BankingTaxes tax;
  final bool isAutomaticPaymentOn;
  final void Function(int taxId)? onPressed;

  const BankingTaxItem({
    super.key,
    required this.tax,
    this.onPressed,
    this.isAutomaticPaymentOn = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _handleTap,
        splashColor: _renderStatusColor().withOpacity(0.1),
        highlightColor: _renderStatusColor().withOpacity(0.05),
        borderRadius: BorderRadius.circular(4),
        child: Container(
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AppColors.baseDivider,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
            child: Row(
              children: [
                _buildStatusIcon(),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMainContent(),
                      const Spacer(),
                      _buildRightContent(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleTap() {
    final taxId = tax.id;
    if (taxId.isNotNull()) {
      onPressed?.call(taxId);
    }
  }

  Widget _buildStatusIcon() {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.baseDivider,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SvgIcon(
            icon: SvgIconData(
              tax.status == BankingTaxStatus.paid 
                ? Constants.icCheck 
                : Constants.icDocumentSingle
            ),
            size: 24,
            color: _renderStatusColor(),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${tax.category.toUpperCase()} - ${getMonthString(tax.month)} ${tax.year}',
          style: AppFonts.golosTextMedium(14, AppColors.baseGrayTitle),
        ),
        const SizedBox(height: 4),
        Text(
          _renderDescriptionText(),
          style: _getDescriptionTextStyle(),
        ),
      ],
    );
  }

  Widget _buildRightContent() {
    return Row(
      children: [
        Text(
          tax.value.toDouble().toMoney(),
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
    );
  }

  TextStyle _getDescriptionTextStyle() {
    return switch (tax.status) {
      BankingTaxStatus.expired => Tokens.typography.paragraph02Regular
          .copyWith(color: Tokens.colors.error.s800),
      BankingTaxStatus.pending when isAutomaticPaymentOn => 
          Tokens.typography.paragraph02Regular
              .copyWith(color: Tokens.colors.success.s600),
      BankingTaxStatus.pending => Tokens.typography.paragraph02Regular
          .copyWith(color: Tokens.colors.brand.s500),
      _ => AppFonts.golosTextRegular(12, AppColors.baseGrayTitle),
    };
  }

  String _renderDescriptionText() {
    final formattedDate = DateFormat('dd/MM/yyyy').format(tax.deadline);
    
    return switch (tax.status) {
      BankingTaxStatus.paid => _getPaidDateText(),
      BankingTaxStatus.pending => 'Vencimento em $formattedDate',
      BankingTaxStatus.expired => 'Venceu em $formattedDate',
      _ => 'Vencimento em $formattedDate',
    };
  }

  String _getPaidDateText() {
    if (tax.paymentDate != null) {
      final paymentDate = DateFormat('dd/MM/yyyy').format(tax.paymentDate!);
      return 'Pago em $paymentDate';
    }
    return 'Pago';
  }

  Color _renderStatusColor() {
    return switch (tax.status) {
      BankingTaxStatus.paid => AppColors.green,
      BankingTaxStatus.pending || BankingTaxStatus.waiting => AppColors.blueHight,
      BankingTaxStatus.expired => AppColors.error,
      _ => AppColors.green,
    };
  }
}
