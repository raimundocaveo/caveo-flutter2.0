import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../providers/analytics_filter_provider.dart';
import '../../../services/fatura_service.dart';
import '../../../services/servico_por_status_service.dart';
import '../../../utils/alert_utils.dart';
import '../../faturas/fatura_main.dart';

class FaturaSubmitAction extends StatefulWidget {
  final Fatura fatura;

  const FaturaSubmitAction({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaSubmitActionState createState() => _FaturaSubmitActionState();
}

class _FaturaSubmitActionState extends State<FaturaSubmitAction> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: isLoading
            ? _buildLoading()
            : Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildImage(context),
                  const SizedBox(
                    height: 16,
                  ),
                  _buildTitle(context),
                  const SizedBox(
                    height: 16,
                  ),
                  _buildMessage(context),
                  const SizedBox(
                    height: 16,
                  ),
                  _buildActionButton(context),
                ],
              ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child:  CircularProgressIndicator(),
    );
  }

  Widget _buildImage(BuildContext context) {
    return const Image(image:  AssetImage('assets/faturar.png'));
  }

  Widget _buildTitle(BuildContext context) {
    return Text('Confirmar faturamento', style: Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 18));
  }

  Widget _buildMessage(BuildContext context) {
    return Text('Em caso de cancelamento futuro das notas pode haver casos de cobrança adicional de acordo com o seu plano.', style: Theme.of(context).textTheme.bodyText2);
  }

  Widget _buildActionButton(BuildContext context) {
    return Column(
      children: [
        RoundedButton(
          label: 'Faturar Agora',
          onPressed: () {
            sendAction(context);
          },
        ),
        const SizedBox(
          height: 16,
        ),
        RoundedButton(
          label: 'Cancelar Faturamento',
          flat: true,
          onPressed: ()=>Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst),
        ),
      ],
    );
  }

  void sendAction(BuildContext context) async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      final servicoService = Provider.of<ServicoPorStatusService>(context, listen: false);
      final chartsService = Provider.of<AnalyticsFilterProvider>(context, listen: false);

      Fatura fatura = widget.fatura;
      setState(() {
        isLoading = true;
      });

      servicoService.state = [];
      await chartsService.refresh();


      final response = await service.create(fatura);

      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);
      if (response.ok) {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);

        AlertUtils.notifySuccess(
          context: context,
          message: 'Faturamento solicitado',
        );
      } else {
        throw new Exception('Erro na criação do faturamento');
      }
    } catch (e) {
      AlertUtils.notifyError(
        context: context,
        message: 'Erro ao solicitar o faturamento.',
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}
