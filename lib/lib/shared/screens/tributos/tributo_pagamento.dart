import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/services/tributo_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TributoPagamentoAction extends StatefulWidget {
  final Tributo tributo;

  const TributoPagamentoAction({Key key, this.tributo}) : super(key: key);

  @override
  _TributoPagamentoActionState createState() => _TributoPagamentoActionState();
}

class _TributoPagamentoActionState extends State<TributoPagamentoAction> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      child: Padding(
        padding: EdgeInsets.all(32),
        child: isLoading
            ? _buildLoading()
            : Column(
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

  Widget _buildLoading() {
    return Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildTotal(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Total "),
        Text(
          widget.tributo.valorFormatado,
          style: Theme.of(context).textTheme.bodyText1.copyWith(
              fontWeight: FontWeight.bold,
              color: Color(0xFF0090FF),
              fontSize: 16),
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
          onPressed: () {
            Navigator.pop(context);
          },
        )),
        SizedBox(
          width: 16,
        ),
        Expanded(
            child: RoundedButton(
          label: "Confirmar",
          onPressed: () {
            sendAction(context);
          },
        )),
      ],
    );
  }

  void sendAction(BuildContext context) async {
    try {
      final service = Provider.of<TributoService>(context, listen: false);
      Tributo tributo = widget.tributo;

      setState(() {
        isLoading = true;
      });

      await service.patch(tributo, body: {"is_pago": true});
      tributo.isPago = true;
      service.commitUpdate(tributo);

      Navigator.pop(context);
    } catch (e) {
      print(e);

      AlertUtils.notifyError(
        context: context,
        message: "Erro ao atualizar o tributo.",
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}
