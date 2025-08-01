import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../domain/value-object/invoice_status.dart';
import '../viewmodel/invoice_viewmodel.dart';

class InvoiceContainerWidget extends StatelessWidget {
  final String? issueAt;
  final String enterpriseName;
  final String amount;
  final InvoiceStatusValueObject status;

  const InvoiceContainerWidget({
    super.key,
    required this.issueAt,
    required this.enterpriseName,
    required this.amount,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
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
                  issueAt: issueAt ?? 'Não faturada',
                  enterpriseName: enterpriseName,
                  status: status,
                ),
                Text(
                  amount,
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.brand.s700,
                  ),
                ),
                SizedBox(width: Tokens.spacing.s8),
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
  final String? issueAt;
  final InvoiceStatusValueObject status;
  final String enterpriseName;
  const InvoiceContainerContent({
    super.key,
    required this.issueAt,
    required this.enterpriseName,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            status.description(),
            style: Tokens.typography.paragraph02Regular.copyWith(
              color:
                  Provider.of<InvoiceViewModel>(context).getTitleColor(status),
            ),
          ),
          Text(
            enterpriseName,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          Text(
            issueAt ?? 'Processando',
            style: Tokens.typography.paragraph02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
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
        borderRadius: BorderRadius.circular(Tokens.spacing.s4),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.monetization_on_outlined,
        color: Provider.of<InvoiceViewModel>(context).getIconColor(status),
      ),
    );
  }
}
