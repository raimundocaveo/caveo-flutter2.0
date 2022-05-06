import 'dart:convert';

import 'package:flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../../components/form_view.dart';
import '../../../components/gradient_button.dart';
import '../../../components/rounded_button.dart';
import '../../../models/servico_model.dart';
import '../../../repositories/apiclient.dart';
import '../../../services/servico_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/tipo_icon_map.dart';
import '../../servicos/servicos_main.dart';
import 'servico_tipo_form.dart';

class ServicoReview extends StatefulWidget {
  Servico servico;
  final bool enableSubmit;
  final bool enableEdit;

  ServicoReview({Key key, this.servico, this.enableSubmit = true, this.enableEdit = false}) : super(key: key);

  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  bool submitProgress = false;

  @override
  Widget build(BuildContext context) {
    _buildServiceArgs(context);
    return FormView(
      pageTitle: 'Serviços',
      title: 'Resumo',
      content: Column(
        children: [
          _buildReviewBody(),
          //widget.enableSubmit ? _buildContinueButton(context) : Container(),
        ],
      ),
      floatingActionButton: _buildButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildButton(){
    if(widget.servico.status == 'PREVISTO' ){
      return _checkStatusService();
    }
    if(widget.enableEdit) {
      return Container();
    }
    if(widget.enableSubmit){
      return _buildContinueButton(
        context,
        onPressed: () async {
          await _submit(context);
        },
      );
    }
  }

  Widget _checkStatusService() {
    if (widget.servico.status == ServicoStatus.PREVISTO.name) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Expanded(
              child: RoundedButton(
                label: "Não Realizado",
                flat: true,
                flatColor: Color(0xFFDF5060),
                flatBorderColor: Color(0xFFDF5060),
                flatTextColor: Colors.white,
                onPressed: () async {
                  await _updateStatusService(status: 'NAO_PRESTADO');
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: RoundedButton(
                label: "Realizado",
                onPressed: () async {
                  await _updateStatusService(status: 'NAO_FATURADO');
                },
              ),
            ),
          ],
        ),
      );
    }
  }

  Future _updateStatusService({String status}) async {
    final service = Provider.of<ServicoService>(context, listen: false);
    widget.servico.status = status;
    try {
      await service.update(widget.servico);
      Navigator.pop(context);
      notifySuccess(context, title: 'Serviço Atualizado');
    } catch (e) {
      notifyFailure(context, title: 'Erro ao atualizar serviço');
    }
  }

  Future _submit(BuildContext context) async {
    Flushbar loadingBar = AlertUtils.notifyLoading(title: 'Aguarde', message: 'Salvando serviço');
    loadingBar..show(context);

    if (!submitProgress) {
      setState(() {
        submitProgress = true;
      });
      final service = Provider.of<ServicoService>(context, listen: false);

      try {
        final servico = widget.servico;
        final response = await service.create(servico);

        if (response.ok) {
          setState(() {
            submitProgress = false;
            loadingBar.dismiss();
          });

          await Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (context) => ServicosMain()), (r) => r.isFirst);

          notifySuccess(context);
        }
      } catch (e) {
        print(e);
        setState(() {
          submitProgress = false;
        });
        loadingBar.dismiss();
        notifyFailure(context);
      }
    }
  }

  void notifyFailure(BuildContext context, {String title}) {
    AlertUtils.notify(
      context: context,
      title: 'Erro',
      message: title ?? 'Não foi possível registrar o serviço.',
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  void notifySuccess(BuildContext context, {String title}) {
    AlertUtils.notify(
      context: context,
      message: title ?? 'Serviço registrado com sucesso.',
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  Widget _buildContinueButton(BuildContext context, {String title, Function onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: GradientButton(
        borderRadius: BorderRadius.circular(32.0),
        child: submitProgress
            ? FittedBox(
                child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
              )
            : Text(title ?? 'Registrar', style: TextStyles.labelButtonText),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).colorScheme.secondary,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0, left: 24, right: 24),
      child: GradientButton(
        borderRadius: BorderRadius.circular(32.0),
        child: submitProgress
            ? FittedBox(
                child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
              )
            : Text(
                'Editar',
                style: Theme.of(context).textTheme.bodyText2.copyWith(color: Colors.white, fontSize: 16.0),
              ),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).colorScheme.secondary,
        onPressed: () async {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoTipoForm()));
        },
      ),
    );
  }

  Widget _buildReviewBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildReviewItem(title: 'Data', value: DateFormatUtils.dMMMY(widget.servico.data)),
          _buildReviewItem(title: 'Hospital', value: widget.servico.cliente.nome),
          _buildReviewItem(title: 'Serviço', value: widget.servico.descricao ?? ''),
          _buildReviewItem(title: 'Tipo', value: widget.servico.tipo.descricao ?? ''),
          _buildReviewItem(title: 'Paciente', value: widget.servico.paciente),
          _buildReviewItem(title: 'Observações', value: widget.servico.observacoes),
          _buildPriceReviewItem(title: 'Valor', price: widget.servico.valorServico),
          _buildReviewItem(title: 'Cor', value: widget.servico.cor ?? ''),
          _buildReviewItem(title: 'Status', value: widget.servico.status ?? ''),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildPriceReviewItem({String title, double price}) {
    if (price != 0.0) {
      return _buildReviewItem(title: 'Valor', value: CurrencyFormat.money(price));
    } else {
      return Container();
    }
  }

  Widget _buildReviewHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 3.0, bottom: 3.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Flexible(
                child: _buildReviewItem(title: 'Data', value: DateFormatUtils.dMMMY(widget.servico.data)),
              ),
              const SizedBox(width: 36.0),
              Flexible(
                child: _buildReviewItem(
                    title: 'Tipo de serviço',
                    value: widget.servico.tipo.descricao,
                    icon: TipoIcons.icon[widget.servico.tipo.descricao]),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem({String title, String value, IconData icon}) {
    if (value != null && value.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyles.labelReviews),
            Row(
              children: [
                ..._buildRowIcon(icon),
                Flexible(
                  child: _buildColorReviewItem(title: title, value: value),
                ),
              ],
            ),
            Divider(),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  Widget _buildColorReviewItem({String title, String value}) {
    if (title == 'Cor') {
      return Container(
        width: 80,
        height: 30,
        decoration: BoxDecoration(
          color: Color(int.parse(value)),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      );
    } else {
      return Text(value, style: TextStyles.labelOptionDialog);
    }
  }

  List<Widget> _buildRowIcon(IconData icon) {
    if (icon != null) {
      return [
        Icon(
          icon,
          size: 16.0,
          color: Theme.of(context).textTheme.bodyText2.color,
        ),
        const SizedBox(width: 8.0)
      ];
    }
    return [];
  }

  void _buildServiceArgs(BuildContext context) {
    if (widget.servico == null) {
      final x = ModalRoute.of(context).settings.arguments as String;
      final Map<String, dynamic> serviceMap = jsonDecode(x);
      widget.servico = Servico.fromJson(serviceMap);
    }
  }
}
