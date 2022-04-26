import 'package:flutter/material.dart';

import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/gradients.dart';
import 'fatura_cancelamento_action.dart';
import 'fatura_submit_action.dart';
import 'fatura_view.dart';

class FaturaReview extends StatefulWidget {
  final Fatura fatura;
  final bool enableSubmit;

  const FaturaReview({Key key, this.fatura, this.enableSubmit}) : super(key: key);

  @override
  _FaturaReviewState createState() => _FaturaReviewState();
}

class _FaturaReviewState extends State<FaturaReview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Container(
        decoration: CaveoGradients.baseGradient(context),
        child: Stack(
          children: [
            Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  color: Colors.white,
                  height: 300,
                )),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: FaturaView(
                  fatura: widget.fatura,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      flexibleSpace: Container(
        decoration: CaveoGradients.baseGradient(context),
      ),
      title: Text(
        'Detalhes da Nota Fiscal',
        style: TextStyles.appbarText,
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
