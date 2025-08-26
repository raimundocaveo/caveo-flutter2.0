import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../domain/value-object/invoice_status.dart';
import '../viewmodel/invoice_viewmodel.dart';

class InvoiceContainerWidget extends StatelessWidget {
  final String? expectedDate;
  final String enterpriseName;
  final String amount;
  final InvoiceStatusValueObject status;
  final String id;
  final VoidCallback onTap;

  const InvoiceContainerWidget({
    super.key,
    required this.expectedDate,
    required this.enterpriseName,
    required this.amount,
    required this.status,
    required this.id,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(Tokens.spacing.s12),
            border: Border.all(color: Tokens.colors.neutral.s200),
          ),
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: Row(
              children: [
                InvoiceContainerIcon(status: status),
                SizedBox(width: Tokens.spacing.s12),
                InvoiceContainerContent(
                  expectedDate: expectedDate,
                  enterpriseName: enterpriseName,
                  status: status,
                ),
                SizedBox(width: Tokens.spacing.s16),
                Text(
                  amount,
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s700,
                  ),
                ),
                SizedBox(width: Tokens.spacing.s16),
                Icon(
                  Icons.chevron_right,
                  color: Tokens.colors.neutral.s500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InvoiceContainerContent extends StatelessWidget {
  final String? expectedDate;
  final InvoiceStatusValueObject status;
  final String enterpriseName;
  const InvoiceContainerContent({
    super.key,
    required this.expectedDate,
    required this.enterpriseName,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                status.description(),
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Provider.of<InvoiceViewModel>(context)
                      .getTitleColor(status),
                ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(width: Tokens.spacing.s4),
              Visibility(
                visible: expectedDate != null,
                child: Text(
                  '•',
                  style: Tokens.typography.paragraph02Regular.copyWith(
                    color: Tokens.colors.neutralDark.s600,
                  ),
                ),
              ),
              SizedBox(width: Tokens.spacing.s4),
              Expanded(
                child: Text(
                  expectedDate?.tryFormatDateString() ?? '',
                  style: Tokens.typography.paragraph03Regular.copyWith(
                    color: Tokens.colors.neutralDark.s600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Text(
            enterpriseName,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutralDark.s600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class InvoiceContainerIcon extends StatelessWidget {
  final InvoiceStatusValueObject status;
  const InvoiceContainerIcon({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:
            Provider.of<InvoiceViewModel>(context).getBackgroundColor(status),
        borderRadius: BorderRadius.circular(Tokens.spacing.s80),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.attach_money_rounded,
        color: Provider.of<InvoiceViewModel>(context).getIconColor(status),
      ),
    );
  }
}
