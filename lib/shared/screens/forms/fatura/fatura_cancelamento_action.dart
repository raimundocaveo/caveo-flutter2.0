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
import '../../faturas/fatura_list.dart';

class FaturaCancelamentoAction extends StatefulWidget {
  final Fatura fatura;
  final bool isExpired;

  const FaturaCancelamentoAction({Key key, this.fatura, this.isExpired}) : super(key: key);

  @override
  _FaturaCancelamentoActionState createState() => _FaturaCancelamentoActionState();
}

class _FaturaCancelamentoActionState extends State<FaturaCancelamentoAction> {
  bool isLoading = false;

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15.0),
          topRight: Radius.circular(15.0),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _buildViewContainerDecoration(context),
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: isLoading
            ? _buildLoading()
            : Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildImage(context),
                  SizedBox(
                    height: 5,
                  ),
                  _buildTitle(context),
                  SizedBox(
                    height: 5,
                  ),
                  _buildMessage(context),
                  SizedBox(
                    height: 5,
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
    return widget.isExpired ? Text("Atenção", style: TextStyles.titleLogin) :  Text("Cancelar nota fiscal", style: TextStyles.titleLogin);
  }

  Widget _buildMessage(BuildContext context) {
    if (widget.isExpired) {
      return Text(
        'O cancelamento só pode ser solicitado até o último dia do mês da emissão da nota fiscal.',
        style: TextStyles.labelReviews,
        textAlign: TextAlign.center,
      );
    } else {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
            text: 'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em ',
            style: TextStyles.labelReviews,
            children: <TextSpan>[
              TextSpan(
                  text: ' contato ',
                  style: TextStyles.labelDestaque,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () async {
                      AuthService suporte = Provider.of<AuthService>(context, listen: false);
                      await suporte.whatsAppNumber().then(
                            (res) => LaunchUrl.launchInBrowser(res),
                          );
                    }),
              TextSpan(text: 'com nosso suporte.', style: TextStyles.labelReviews),
            ]),
      );
    }
  }

  Widget _buildActionButton(BuildContext context) {
    if (widget.isExpired) {
      return Row(
        children: [
          Expanded(
            child: RoundedButton(
              label: "Ok",
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      );
    } else {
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
                sendAction(context);
              },
            ),
          ),
          SizedBox(
            width: 16,
          ),
          Expanded(
            child: RoundedButton(
              label: "Não",
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      );
    }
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
