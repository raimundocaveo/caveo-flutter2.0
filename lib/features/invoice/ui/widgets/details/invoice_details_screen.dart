import 'package:flutter/material.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../home/home/widgets/header_background_widget.dart';
import 'invoice_status_label_widget.dart';

class InvoiceDetailScreen extends StatefulWidget {
  const InvoiceDetailScreen({
    super.key,
  });

  @override
  State<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends State<InvoiceDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Tokens.colors.darkBackground.s500,
        title: Text(
          'Detalhes da Fatura',
          style:
              Tokens.typography.heading02Medium.copyWith(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackgroundWidget(
              alignment: Alignment.topCenter,
              children: [
                SizedBox(
                  height: Tokens.spacing.s20,
                ),
                const _Icon(),
                SizedBox(
                  height: Tokens.spacing.s16,
                ),
                const InvoiceStatusLabelWidget(),
                SizedBox(
                  height: Tokens.spacing.s16,
                ),
                Text(
                  'R\$ 1.000,00 ',
                  style: Tokens.typography.display01SemiBold.copyWith(
                    color: Tokens.colors.lightBackground.s50,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: Tokens.spacing.s8,
                ),
                const _Details(),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const _DetailsIssueDate(),
          SizedBox(
            width: Tokens.spacing.s8,
          ),
          SizedBox(
            width: Tokens.spacing.s8,
            child: Text(
              '•',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.lightBackground.s50,
              ),
            ),
          ),
          SizedBox(
            width: Tokens.spacing.s8,
          ),
          const _DetailsBusinessPayer(),
        ],
      ),
    );
  }
}

class _DetailsBusinessPayer extends StatelessWidget {
  const _DetailsBusinessPayer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        'Hospital Sírio Libanês fdjkaljflkd jfkldsjflkdsjflkdsjflk l',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.lightBackground.s50,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }
}

class _DetailsIssueDate extends StatelessWidget {
  const _DetailsIssueDate({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          size: Tokens.spacing.s16,
          Icons.calendar_today_outlined,
          color: Tokens.colors.lightBackground.s50,
        ),
        SizedBox(
          width: Tokens.spacing.s4,
        ),
        Text(
          '20/10/2023',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.lightBackground.s50,
          ),
        ),
      ],
    );
  }
}

class _Icon extends StatelessWidget {
  const _Icon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s50,
        shape: BoxShape.circle,
      ),
      padding: EdgeInsets.all(Tokens.spacing.s12),
      child: Icon(
        Icons.photo_camera_outlined,
        size: 48,
        color: Tokens.colors.darkBackground.s500,
      ),
    );
  }
}
