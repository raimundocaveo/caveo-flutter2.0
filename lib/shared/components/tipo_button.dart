import 'package:caveo/shared/models/tipo_model.dart';
import 'package:flutter/material.dart';

class TipoButton extends StatelessWidget {
  final Tipo tipo;
  final IconData icon;
  const TipoButton({this.tipo, this.icon});

  @override
  Widget build(BuildContext context) {
    return _buildTipoButton(this.tipo, this.icon, context);
  }

  Container _buildTipoButton(Tipo tipo, IconData icon, BuildContext context) {
    return Container(
      height: 72.0,
      margin: EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: FlatButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.black12)),
        padding: EdgeInsets.zero,
        onPressed: () {
          _showDatePicker(context);
        },
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(icon, context),
              _buildDescription(tipo, context),
              Spacer(),
              Icon(
                Icons.chevron_right,
                size: 24.0,
                color: Colors.black26,
              )
            ],
          ),
        ),
      ),
    );
  }

  Padding _buildDescription(Tipo tipo, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(tipo.descricao,
          style:
              Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
    );
  }

  Container _buildIcon(IconData icon, BuildContext context) {
    return Container(
      width: 52.0,
      height: 52.0,
      decoration: BoxDecoration(
          color: Color(0xffE9EEF6), borderRadius: BorderRadius.circular(8.0)),
      child: Icon(
        icon,
        size: 26.0,
        color: Theme.of(context).accentColor,
      ),
    );
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );
    print(datetime.toString());
    print(tipo.exibirCampoDescricao);
    print(tipo.tipoPessoa);
  }
}
