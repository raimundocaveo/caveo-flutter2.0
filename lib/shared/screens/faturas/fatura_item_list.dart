import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturaItemList extends StatelessWidget {
  final Fatura fatura;
  final Function onPressed;

  const FaturaItemList({Key key, this.fatura, this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55.0,
      margin: EdgeInsets.symmetric(vertical: 4.0),
      child: FlatButton(
        onPressed: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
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
      Icons.query_builder,
      size: 24.0,
      color: Colors.black12,
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(fatura.dataEmissaoFormatada, context),
        Spacer(),
        _buildSubtitle(fatura.cliente.nome, context)
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(label,
          style:
              Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(subtitle, style: Theme.of(context).textTheme.caption),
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
