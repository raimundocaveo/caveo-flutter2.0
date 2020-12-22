import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:flutter/material.dart';

class TributoPagamentoAction extends StatefulWidget {
  final Tributo tributo;

  const TributoPagamentoAction({Key key, this.tributo}) : super(key: key);

  @override
  _TributoPagamentoActionState createState() => _TributoPagamentoActionState();
}

class _TributoPagamentoActionState extends State<TributoPagamentoAction> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTotal(context),
            _buildMessage(context),
            _buildActionButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTotal(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Total "),
        Text(widget.tributo.valorFormatado,
          style: Theme.of(context)
              .textTheme
              .bodyText1
              .copyWith(fontWeight: FontWeight.bold, color: Color(0xFF0090FF), fontSize: 16),
        )
      ],
    );
  }

  Widget _buildMessage(BuildContext context) {
    return Text("Confirma que realizou o pagamento deste boleto?");
  }

  Widget _buildActionButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: RoundedButton(
          label: "Cancelar",
          flat: true,
        )),
        SizedBox(
          width: 16,
        ),
        Expanded(child: RoundedButton(label: "Confirmar")),
      ],
    );
  }
}
