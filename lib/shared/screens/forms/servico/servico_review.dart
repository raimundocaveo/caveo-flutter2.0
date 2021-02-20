import 'dart:convert';

import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/servicos/servicos_main.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/services/http_entity_service.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:caveo/shared/utils/tipo_icon_map.dart';
import 'package:flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

class ServicoReview extends StatefulWidget {
  ServicoReview({Key key, this.servico, this.enableSubmit = true})
      : super(key: key);
  final Servico servico;
  final bool enableSubmit;

  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  bool submitProgress = false;

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: "Serviços",
      title: "Resumo",
      content: Expanded(
        child: Column(
          children: [
            _buildReviewHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(),
            ),
            _buildReviewBody(),
            Spacer(),
            widget.enableSubmit ? _buildContinueButton(context) : Container()
          ],
        ),
      ),
    );
  }

  Future _submit(BuildContext context) async {
    Flushbar loadingBar =
        AlertUtils.notifyLoading(title: "Aguarde", message: "Salvando serviço");
    loadingBar..show(context);

    if (!submitProgress) {
      setState(() {
        submitProgress = true;
      });
      final service = Provider.of<ServicoService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      Myself myself = await authService.myself();

      Servico tempServico = widget.servico;
      tempServico.empresa = myself.empresa;
      print(tempServico.toJson());
      print(tempServico.empresa.id);
      try {
        HttpEntityResponse response =
            await service.create(widget.servico, autoCommit: true);
        if (response.ok) {
          setState(() {
            submitProgress = false;
            loadingBar.dismiss();
          });
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => ServicosMain()),
              (r) => r.isFirst);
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
      title: "Erro",
      message: "Não foi possível registrar o serviço.",
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  notifySuccess(BuildContext context) {
    AlertUtils.notify(
      context: context,
      message: "Serviço registrado com sucesso.",
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      child: GradientButton(
        borderRadius: BorderRadius.circular(32.0),
        child: submitProgress
            ? FittedBox(
                child: SpinKitThreeBounce(
                    size: 30, color: Colors.white.withAlpha(100)),
              )
            : Text("Registrar",
                style: Theme.of(context)
                    .textTheme
                    .bodyText2
                    .copyWith(color: Colors.white, fontSize: 16.0)),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).accentColor,
        onPressed: () async {
          await _submit(context);
        },
      ),
    );
  }

  Widget _buildReviewBody() {
    String subtipoTitle = widget.servico.tipo.descricao == "Plantão"
        ? "Plantão"
        : "Plano de saúde";
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildReviewItem(
              title: widget.servico.tipo.tipoPessoa == "FISICA"
                  ? "Paciente"
                  : "Hospital",
              value: widget.servico.cliente.nome),
          _buildReviewItem(title: "Serviço", value: widget.servico.descricao),
          _buildReviewItem(title: "Paciente", value: widget.servico.paciente),
          _buildReviewItem(
              title: subtipoTitle, value: widget.servico.subtipo?.descricao),
          _buildReviewItem(
              title: "Observações", value: widget.servico.observacoes)
        ],
      ),
    );
  }

  Widget _buildReviewHeader() {
    return Padding(
      padding: const EdgeInsets.only(
          left: 16.0, right: 16.0, top: 16.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Flexible(
                child: _buildReviewItem(
                    title: "Data",
                    value: DateFormatUtils.dMMMY(widget.servico.data)),
              ),
              SizedBox(width: 36.0),
              Flexible(
                child: _buildReviewItem(
                    title: "Tipo de serviço",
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
            Text(title, style: Theme.of(context).textTheme.caption),
            SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ..._buildRowIcon(icon),
                Flexible(
                  child:
                      Text(value, style: Theme.of(context).textTheme.bodyText2),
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
        SizedBox(width: 8.0)
      ];
    }
    return [];
  }
}
