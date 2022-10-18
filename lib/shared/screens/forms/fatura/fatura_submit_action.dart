import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../providers/analytics_filter_provider.dart';
import '../../../services/fatura_service.dart';
import '../../../services/servico_por_status_service.dart';
import '../../faturas/fatura_main.dart';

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
                  _sendAction(context);
                },
              ),
              const SizedBox(
                height: 16,
              ),
              RoundedButton(
                  label: 'Cancelar Faturamento',
                  flat: true,
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);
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

  Future<void> _sendAction(BuildContext context) async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      final servicoService = Provider.of<ServicoPorStatusService>(context, listen: false);
      final chartsService = Provider.of<AnalyticsFilterProvider>(context, listen: false);

      final fatura = widget.fatura;
      setState(() {
        isLoading = true;
      });

      servicoService.state = [];
      await chartsService.refresh();

      final response = await service.create(fatura!);

      // await Navigator.pushAndRemoveUntil(
      //     context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);

      if (response.ok) {
        await Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);

        // AlertUtils.notifySuccess(
        //   context: context,
        //   message: 'Faturamento solicitado',
        // );
      } else {
        throw Exception('Erro na criação do faturamento');
      }
    } on Exception catch (_) {
      // AlertUtils.notifyError(
      //   context: context,
      //   message: 'Erro ao solicitar o faturamento.',
      // );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}
