import 'package:caveo/shared/models/servico_model.dart';
import 'package:flutter/material.dart';

class ServicoItemList extends StatelessWidget {
  final Servico servico;
  final Function onPressed;

  const ServicoItemList({Key key, this.servico, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.green,
      height: 65.0,
      margin: EdgeInsets.symmetric(vertical: 2.0),
      child: TextButton(
        style: TextButton.styleFrom(
          primary: Colors.black,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 6.0,
          ),
          child: Row(
            children: [
              _buildIcon(context),
              _buildContent(context),
              Spacer(),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    return Icon(
      servico.isFaturado ? Icons.check_circle : Icons.query_builder,
      size: 24.0,
      color: servico.isFaturado ? Colors.green : Colors.black12,
    );
  }

  Widget _buildContent(BuildContext context) {
    String subtitle = [
      if (servico.tipo != null) servico.tipo?.descricao,
      if (servico.subtipo != null) servico.subtipo?.descricao,
      if (servico.cliente != null) servico.cliente?.nome,
    ].where((element) => element != null).join(" - ");

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(servico.dataFormatada, context),
        Spacer(),
        _buildSubtitle(subtitle, context),
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(label, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(subtitle, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.caption),
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return Icon(
      Icons.chevron_right,
      size: 24.0,
      color: Colors.black26,
    );
  }
}
