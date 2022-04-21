import 'package:flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../../components/form_view.dart';
import '../../../components/gradient_button.dart';
import '../../../models/servico_model.dart';
import '../../../services/servico_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/tipo_icon_map.dart';
import '../../servicos/servicos_main.dart';
import 'plantao/calendar_view.dart';

class ServicoReview extends StatefulWidget {
  final Servico servico;
  final bool enableSubmit;

  const ServicoReview({Key key, this.servico, this.enableSubmit = true}) : super(key: key);


  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  bool submitProgress = false;

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Serviços',
      title: 'Resumo',
      content: Expanded(
        child: Column(
          children: [
            _buildReviewHeader(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(),
            ),
            _buildReviewBody(),
            const Spacer(),
            widget.enableSubmit ? _buildContinueButton(context) : Container()
          ],
        ),
      ),
    );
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

          if(servico.tipo.descricao == 'Plantão'){
            await Navigator.pushAndRemoveUntil(
                context, MaterialPageRoute(builder: (context) => CalendarView()), (r) => r.isFirst);
          }else{
            await Navigator.pushAndRemoveUntil(
                context, MaterialPageRoute(builder: (context) => ServicosMain()), (r) => r.isFirst);
          }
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

  notifyFailure(BuildContext context) {
    AlertUtils.notify(
      context: context,
      title: 'Erro',
      message: 'Não foi possível registrar o serviço.',
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  notifySuccess(BuildContext context) {
    AlertUtils.notify(
      context: context,
      message: 'Serviço registrado com sucesso.',
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0, left: 24, right: 24),
      child: GradientButton(
        borderRadius: BorderRadius.circular(32.0),
        child: submitProgress
            ? FittedBox(
                child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
              )
            : Text('Registrar',
                style: Theme.of(context).textTheme.bodyText2.copyWith(color: Colors.white, fontSize: 16.0)),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).colorScheme.secondary,
        onPressed: () async {
          await _submit(context);
        },
      ),
    );
  }

  Widget _buildReviewBody() {
    String subtipoTitle;
    if (widget.servico.tipo.descricao == 'Plantão') {
      subtipoTitle = 'Plantão';
    } else if (widget.servico.tipo.descricao == 'Convênio') {
      subtipoTitle = 'Plano de saúde';
    } else {
      subtipoTitle = 'Outros';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildReviewItem(title: 'Hospital', value: widget.servico.cliente.nome),
          _buildReviewItem(title: 'Serviço', value: widget.servico.descricao ?? ''),
          _buildReviewItem(title: 'Paciente', value: widget.servico.paciente),
          subtipoTitle != 'Outros'
              ? _buildReviewItem(title: subtipoTitle, value: widget.servico.subtipo.descricao ?? '')
              : const SizedBox(),
          _buildReviewItem(title: 'Observações', value: widget.servico.observacoes),
          widget.servico.valorServico != 0
              ?
          _buildReviewItem(title: 'Valor', value: CurrencyFormat.money(widget.servico.valorServico) ?? '')
              : const SizedBox(),
          _buildReviewItem(title: 'Cor', value: widget.servico.cor ?? '')
        ],
      ),
    );
  }

  Widget _buildReviewHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 3.0, bottom: 3.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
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
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyles.labelReviews),
            Row(
              children: [
                ..._buildRowIcon(icon),
                Flexible(
                  child: title == 'Cor'
                      ? Container(
                    width: 80,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Color(int.parse(value)),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                  )
                      : Text(value, style: TextStyles.labelOptionDialog),
                ),
              ],
            ),
          ],
        ),
      );
    } else {
      return Container();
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
}
