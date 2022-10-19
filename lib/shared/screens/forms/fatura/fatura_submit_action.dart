import 'package:flutter/material.dart';

import '../../../../support/styles/application_typography.dart';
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
          const Text('Confirmar faturamento', style: ApplicationTypography.titleLogin),
          const SizedBox(
            height: 5,
          ),
          const Text(
            'Em caso de cancelamento futuro das notas pode haver casos de cobrança adicional de acordo com o seu plano.',
            style: ApplicationTypography.labelReviews,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 5,
          ),
          Column(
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
              RoundedButton(
                  label: 'Cancelar Faturamento',
                  flat: true,
                  onPressed: () {
                    Navigator.pop(context, false);
                    EventTrigger.triggerEvent(event: Event.cancelou_solicitacao_nota_fiscal);
                  }),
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
