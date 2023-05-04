import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../services/auth_service.dart';
import '../../../utils/launch_url.dart';

class FaturaCancelamentoAction extends StatefulWidget {
  final Fatura? fatura;
  final bool? isExpired;

  const FaturaCancelamentoAction({super.key, this.fatura, this.isExpired});

  @override
  _FaturaCancelamentoActionState createState() => _FaturaCancelamentoActionState();
}

class _FaturaCancelamentoActionState extends State<FaturaCancelamentoAction> {
  bool isLoading = false;

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.background,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(15.0),
        topRight: Radius.circular(15.0),
      ),
    );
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
                  const SizedBox(
                    height: 5,
                  ),
                  _buildTitle(context),
                  const SizedBox(
                    height: 5,
                  ),
                  _buildMessage(context),
                  const SizedBox(
                    height: 5,
                  ),
                  _buildActionButton(context),
                ],
              ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildImage(BuildContext context) {
    return const Image(image: AssetImage('assets/cancelar.png'));
  }

  Widget _buildTitle(BuildContext context) {
    return widget.isExpired!
        ? Text('Atenção', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey))
        : Text('Cancelar nota fiscal', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey));
  }

  Widget _buildMessage(BuildContext context) {
    if (widget.isExpired!) {
      return Text(
        'O cancelamento só pode ser solicitado até o último dia do mês da emissão da nota fiscal.',
        style: AppFonts.golosTextMedium(14, AppColors.darkGrey02),
        textAlign: TextAlign.center,
      );
    } else {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: 'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em ',
          style: AppFonts.golosTextMedium(14, AppColors.darkGrey02),
          children: <TextSpan>[
            TextSpan(
              text: ' contato ',
              style: AppFonts.golosTextSemiBold(16, AppColors.baseBlue01),
              recognizer: TapGestureRecognizer()
                ..onTap = () async {
                  final suporte = Provider.of<AuthService>(context, listen: false);
                  await suporte.whatsAppNumber().then((res) => LaunchUrl.launchInBrowser(res));
                },
            ),
            TextSpan(text: 'com nosso suporte.', style: AppFonts.golosTextMedium(14, AppColors.darkGrey02)),
          ],
        ),
      );
    }
  }

  Widget _buildActionButton(BuildContext context) {
    if (widget.isExpired!) {
      return Row(
        children: [
          Expanded(
            child: RoundedButton(
              label: 'Ok',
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
              label: 'Sim, desejo',
              flat: true,
              flatColor: const Color(0xFFDF5060),
              flatBorderColor: const Color(0xFFDF5060),
              flatTextColor: Colors.white,
              onPressed: () {
                EventTrigger.triggerEvent(event: Event.cancelou_solicitacao_nota_fiscal);
                Navigator.pop(context, true);
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: RoundedButton(
              label: 'Não',
              onPressed: () => Navigator.pop(context, false),
            ),
          ),
        ],
      );
    }
  }
}
