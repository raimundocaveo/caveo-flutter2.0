import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';

class FaturaSubmitAction extends StatefulWidget {
  final Fatura? fatura;

  const FaturaSubmitAction({super.key, this.fatura});

  @override
  _FaturaSubmitActionState createState() => _FaturaSubmitActionState();
}

class _FaturaSubmitActionState extends State<FaturaSubmitAction> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 420,
      decoration: BoxDecorationApp.containerTopRounded,
      child: Padding(padding: const EdgeInsets.all(20), child: _buildBody),
    );
  }

  Widget get _buildBody {
    if (!isLoading) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Image(
            image: AssetImage('assets/faturar.png'),
          ),
          const SizedBox(
            height: 16,
          ),
          Text('Confirmar faturamento', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey)),
          const SizedBox(
            height: 5,
          ),
          Text(
            'Em caso de cancelamento futuro das notas pode haver casos de cobrança adicional de acordo com o seu plano.',
            style: AppFonts.golosTextMedium(14, AppColors.darkGrey02),
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 5,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RoundedButton(
                label: 'Faturar Agora',
                onPressed: () {
                  EventTrigger.triggerEvent(event: Event.solicitou_nota_fiscal);
                  Navigator.pop(context, true);
                },
              ),
              const SizedBox(
                height: 16,
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context, false);
                  EventTrigger.triggerEvent(event: Event.cancelou_solicitacao_nota_fiscal);
                },
                //TODO : Componentizar
                style: OutlinedButton.styleFrom(
                  foregroundColor: ApplicationColors.baseBlue01,
                  fixedSize: const Size.fromHeight(50),
                  textStyle: AppFonts.golosTextSemiBold(17, AppColors.darkGrey),
                  backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
                  side: const BorderSide(color: ApplicationColors.baseBlue01),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
                ),
                child: const Text('Cancelar Faturamento'),
              ),
            ],
          ),
        ],
      );
    }
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
