import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/services/fatura_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../services/auth_service.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/launch_url.dart';

class FaturaCancelamentoAction extends StatefulWidget {
  final Fatura fatura;

  const FaturaCancelamentoAction({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaCancelamentoActionState createState() =>
      _FaturaCancelamentoActionState();
}

class _FaturaCancelamentoActionState extends State<FaturaCancelamentoAction> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      child: Padding(
        padding: EdgeInsets.all(32),
        child: isLoading
            ? _buildLoading()
            : Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildImage(context),
                  SizedBox(
                    height: 16,
                  ),
                  _buildTitle(context),
                  SizedBox(
                    height: 16,
                  ),
                  _buildMessage(context),
                  SizedBox(
                    height: 16,
                  ),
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

  Widget _buildImage(BuildContext context) {
    return Image(image: AssetImage("assets/cancelar.png"));
  }

  Widget _buildTitle(BuildContext context) {
    return Text("Cancelar nota fiscal",
        style: Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 18));
  }

  Widget _buildMessage(BuildContext context) {
    return Text(
        "A solicitação de cancelamento de uma nota acarretará em uma cobrança adicional de acordo com o seu plano. Deseja cancelar mesmo assim?",
        style: Theme.of(context).textTheme.bodyText2);
  }

  Widget _buildActionButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: RoundedButton(
          label: "Sim, desejo",
          flat: true,
          flatColor: Color(0xFFDF5060),
          flatBorderColor: Color(0xFFDF5060),
          flatTextColor: Colors.white,
          onPressed: () {
            print("CANCELAR");
            sendAction(context);
          },
        )),
        SizedBox(
          width: 16,
        ),
        Expanded(
            child: RoundedButton(
          label: "Não",
        )),
      ],
    );
  }

  void sendAction(BuildContext context) async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      Fatura fatura = widget.fatura;

      setState(() {
        isLoading = true;
      });

      await service.solicitarCancelamento(fatura);
      Navigator.pop(context);

      AlertUtils.notifySuccess(
        context: context,
        message: "Cancelamento solicitado",
      );
    } catch (e) {
      print(e);
      AlertUtils.notifyError(
        context: context,
        message: "Erro ao solicitar o cancelamento.",
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}
