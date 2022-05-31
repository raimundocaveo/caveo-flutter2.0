import 'dart:convert';

import 'package:flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../support/components/continue_button.dart';
import '../../../../support/components/dialog_confirmation_message.dart';
import '../../../../support/components/review_item.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../models/servico_model.dart';
import '../../../services/servico_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../servicos/servicos_main.dart';

class ServicoReview extends StatefulWidget {
  Servico servico;
  final bool enableSubmit;
  final bool enableEdit;

  ServicoReview(
      {Key key,
      this.servico,
      this.enableSubmit = true,
      this.enableEdit = false})
      : super(key: key);

  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  bool submitProgress = false;

  @override
  Widget build(BuildContext context) {
    _loadServiceArgs(context);
    return FormView(
      pageTitle: 'Serviços',
      title: 'Resumo',
      content: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ReviewItem(
                    title: 'Data',
                    value: DateFormatUtils.dMMMY(widget.servico.data)),
                ReviewItem(
                    title: 'Hospital', value: widget.servico.cliente.nome),
                ReviewItem(title: 'Serviço', value: widget.servico.descricao),
                ReviewItem(title: 'Tipo', value: widget.servico.tipo.descricao),
                ReviewItem(title: 'Paciente', value: widget.servico.paciente),
                ReviewItem(
                    title: 'Observações', value: widget.servico.observacoes),
                _buildPriceReviewItem(
                    title: 'Valor', price: widget.servico.valorServico),
                ReviewItem(title: 'Cor', value: widget.servico.cor),
                ReviewItem(title: 'Status', value: widget.servico.status),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buttonTypeHelper(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buttonTypeHelper() {
    if (widget.servico.status == 'PREVISTO') {
      return _checkStatusService;
    } else if (widget.enableSubmit) {
      return ContinueButton(
        submitProgress: true,
        onPressed: () async => await _submit(context),
      );
    }
    return Container();
  }

  Widget get _checkStatusService {
    if (widget.servico.status == ServicoStatus.PREVISTO.name) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Expanded(
              child: RoundedButton(
                label: 'Não Realizado',
                flat: true,
                flatColor: const Color(0xFFDF5060),
                flatBorderColor: const Color(0xFFDF5060),
                flatTextColor: Colors.white,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) => DialogConfirmMessage(
                      title: 'Cancelar serviço',
                      image: 'assets/faturar.png',
                      subtitle:
                          'Após a ação, poderão ser adicionados impostos posteriores',
                      textButtonCancel: 'Cancelar',
                      textButtonConfirm: 'Confirmar',
                      onPressed: () async {
                        await _updateStatusService(status: 'FATURADO');
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: RoundedButton(
                label: 'Realizado',
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) => DialogConfirmMessage(
                      title: 'Cancelar serviço',
                      image: 'assets/faturar.png',
                      subtitle:
                          'Após a ação, poderão ser adicionados impostos posteriores',
                      textButtonCancel: 'Cancelar',
                      textButtonConfirm: 'Confirmar',
                      onPressed: () async {
                        await _updateStatusService(status: 'NAO_FATURADO');
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }
    return Container();
  }

  Future _updateStatusService({String status}) async {
    final service = Provider.of<ServicoService>(context, listen: false);
    widget.servico.status = status;
    try {
      await service.update(widget.servico);
      Navigator.pop(context);
      AlertUtils.notifySuccess(context: context, message: 'Serviço Atualizado');
    } on Exception catch (_) {
      AlertUtils.notifyError(
          context: context, message: 'Erro ao atualizar serviço');
    }
  }

  void get _checkFutureServicePlan {
    if (DateTime.now().isBefore(DateTime.parse(widget.servico.data))) {
      widget.servico.previsto = true;
    } else {
      widget.servico.previsto = false;
    }
  }

  Future _submit(BuildContext context) async {
    Flushbar loadingBar =
        AlertUtils.notifyLoading(title: 'Aguarde', message: 'Salvando serviço');
    loadingBar..show(context);

    if (!submitProgress) {
      setState(() {
        submitProgress = true;
      });
      final service = Provider.of<ServicoService>(context, listen: false);
      _checkFutureServicePlan;
      final servico = widget.servico;
      try {
        final response = await service.create(servico);
        if (response.ok) {
          setState(() {
            submitProgress = false;
            loadingBar.dismiss();
          });

          await Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => ServicosMain()),
              (r) => r.isFirst);

          AlertUtils.notifySuccess(
              context: context, message: 'Serviço registrado com sucesso.');
        }
      } on Exception catch (_) {
        setState(() {
          submitProgress = false;
        });
        await loadingBar.dismiss();
        AlertUtils.notifyError(context: context);
      }
    }
  }

  Widget _buildPriceReviewItem({String title, double price}) {
    if (price != 0.0) {
      return ReviewItem(title: 'Valor', value: CurrencyFormat.money(price));
    }
    return Container();
  }

  void _loadServiceArgs(BuildContext context) {
    if (widget.servico == null) {
      final x = ModalRoute.of(context).settings.arguments as String;
      final Map<String, dynamic> serviceMap = jsonDecode(x);
      widget.servico = Servico.fromJson(serviceMap);
    }
  }
}
