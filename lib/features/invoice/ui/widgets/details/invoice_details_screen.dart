import 'package:flutter/material.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../home/home/widgets/header_background_widget.dart';
import 'invoice_detail_widget.dart';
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
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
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
                  const InvoiceDetailWidget()
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Tokens.spacing.s20,
                  vertical: Tokens.spacing.s20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sobre a nota fiscal',
                      style: Tokens.typography.heading02Medium,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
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
