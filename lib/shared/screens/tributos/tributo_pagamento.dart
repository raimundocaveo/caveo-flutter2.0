import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/application_typography.dart';
import '../../components/rounded_button.dart';
import '../../models/tributo_model.dart';
import '../../providers/home_app_provider.dart';
import '../../services/tributo_service.dart';
import '../../utils/alert_utils.dart';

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
    return SizedBox(
      height: 250,
      child: Padding(
        padding: const EdgeInsets.all(32),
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
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildTotal(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Total: ',
          style: ApplicationTypography.labelTerms,
          textAlign: TextAlign.center,
        ),
        Text('R\$ ${widget.tributo.value}', style: ApplicationTypography.labelDestaqueValor),
      ],
    );
  }

  Widget _buildMessage(BuildContext context) {
    return const Text(
      'Confirma que realizou o pagamento deste boleto?',
      style: ApplicationTypography.labelTerms,
      textAlign: TextAlign.center,
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: RoundedButton(
            label: 'Cancelar',
            flat: true,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        const SizedBox(
          width: 16,
        ),
        Expanded(
          child: RoundedButton(
            label: 'Confirmar',
            onPressed: () {
              sendAction(context);
            },
          ),
        ),
      ],
    );
  }

  Future<void> sendAction(BuildContext context) async {
    try {
      final service = Provider.of<TributoService>(context, listen: false);
      final tributo = widget.tributo;

      setState(() {
        isLoading = true;
      });

      await service.patch(tributo, body: {'situacao_pagamento_medico': true});
      tributo.isEnterprisePaymentVerified = true;
      service.commitUpdate(tributo);

      final tributosProvider = Provider.of<HomeAppProvider>(context, listen: false);
      tributosProvider.updateCounter();

      Navigator.pop(context);
    } catch (e) {
      print(e);
      AlertUtils.notifyError(
        context: context,
        message: 'Erro ao atualizar o tributo.',
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}
