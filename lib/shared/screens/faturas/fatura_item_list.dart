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
              Expanded(child: _buildContent(context),),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    return Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
            color: fatura.style.color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8.0)),
        child: Center(
            child: Icon(
          fatura.style.icon,
          size: 24.0,
          color: fatura.style.color,
        )));
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(fatura.cliente.nome, context),
        Spacer(),
        _buildSubtitle(fatura.dataEmissaoFormatada, context)
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context,
      {TextStyle textStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(label,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .bodyText1
              .copyWith(fontSize: 16.0)
              .merge(textStyle)),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context,
      {TextStyle textStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(subtitle,
          style: Theme.of(context).textTheme.caption.merge(textStyle)),
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildLabel(fatura.valorServicosFormatado, context,
            textStyle: TextStyle(color: fatura.style.color)),
        Spacer(),
        _buildSubtitle(fatura.formattedCountServicos, context)
      ],
    );
  }
}
