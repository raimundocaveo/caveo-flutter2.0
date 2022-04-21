import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_cancelamento_action.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_submit_action.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_view.dart';
import 'package:flutter/material.dart';

import '../../../utils/date_format_utils.dart';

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
      child: FaturaView(
        fatura: widget.fatura,
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    Fatura fatura = widget.fatura;
    bool showCancelButton = (fatura.status == 'FATURADO' || fatura.status == 'FATURAMENTO_SOLICITADO');
    bool buttonVisible = widget.enableSubmit || showCancelButton;

    if (buttonVisible) {
      return Container(
          padding: EdgeInsets.only(left: 32),
          child: widget.enableSubmit ? _buildSubmitButton(context, fatura) : _buildCancelButton(context, fatura));
    }

    return Container();
  }

  Widget _buildSubmitButton(BuildContext context, Fatura fatura) {
    return RoundedButton(
        label: "Faturar",
        onPressed: () {
          if (fatura != null) {
            showModalBottomSheet(
                context: context,
                elevation: 32,
                builder: (BuildContext bc) {
                  return FaturaSubmitAction(fatura: fatura);
                });
          }
        });
  }

  Widget _buildCancelButton(BuildContext context, Fatura fatura) {
    bool isExpired = DateFormatUtils.month(fatura.dataEmissao) != DateFormatUtils.month(DateTime.now().toString());

    return RoundedButton(
        label: fatura.status == 'FATURAMENTO_SOLICITADO' ? "Cancelar Solicitação" :  "Cancelar Nota Fiscal",
        onPressed: () {
          if (!fatura.isCancelado) {
            showModalBottomSheet(
                backgroundColor: Colors.transparent,
                context: context,
                elevation: 32,
                builder: (BuildContext bc) {
                  return FaturaCancelamentoAction(fatura: fatura, isExpired: isExpired);
                });
          }
        },
        flat: true,
        flatColor: isExpired ? Color(0xFFE88E97) : Color(0xFFDF5060),
        flatBorderColor: isExpired ? Color(0xFFE88E97) : Color(0xFFDF5060),
        flatTextColor: Colors.white);
  }
}
