import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/services/tributo_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/home_app_provider.dart';
import '../../utils/app_text_styles.dart';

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
    return const Center(
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildTotal(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Total: ',
          style: TextStyles.labelTerms,
          textAlign: TextAlign.center,
        ),
        Text('R\$ ${widget.tributo.valor}', style: TextStyles.labelDestaqueValor),
      ],
    );
  }

  Widget _buildMessage(BuildContext context) {
    return Text(
      'Confirma que realizou o pagamento deste boleto?',
      style: TextStyles.labelTerms,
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
        SizedBox(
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

  void sendAction(BuildContext context) async {
    try {
      final service = Provider.of<TributoService>(context, listen: false);
      Tributo tributo = widget.tributo;

      setState(() {
        isLoading = true;
      });

      await service.patch(tributo, body: {"situacao_pagamento_medico": true});
      tributo.situacaoPagamentoMedico = true;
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
