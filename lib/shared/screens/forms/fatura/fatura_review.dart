import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_cancelamento_action.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_view.dart';
import 'package:flutter/material.dart';

class FaturaReview extends StatefulWidget {
  final Fatura fatura;
  final bool enableSubmit;

  FaturaReview({this.fatura, this.enableSubmit});

  @override
  _FaturaReviewState createState() => _FaturaReviewState();
}

class _FaturaReviewState extends State<FaturaReview> {
  @override
  Widget build(BuildContext context) {
    return PageContainer(
      rounded: true,
      pageTitle: "Detalhes da Nota Fiscal",
      floatingActionButton: _buildFloatingActionButton(context),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: FaturaView(
          fatura: widget.fatura,
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    Fatura fatura = widget.fatura;

    if (fatura.hasNotaFiscal && fatura.isNotaAutorizada) {
      return Container(
          padding: EdgeInsets.only(left: 32),
          child: RoundedButton(
              label: "Cancelar Nota Fiscal",
              onPressed: () {
                if (!fatura.isCancelado) {
                  showModalBottomSheet(
                      context: context,
                      elevation: 32,
                      builder: (BuildContext bc) {
                        return FaturaCancelamentoAction(fatura: fatura);
                      });
                }
              },
              flat: true,
              flatColor: Color(0xFFDF5060),
              flatBorderColor: Color(0xFFDF5060),
              flatTextColor: Colors.white));
    }

    return Container();
  }
}
