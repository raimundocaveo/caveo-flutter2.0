import 'package:caveo/shared/models/cliente_model.dart';
import 'package:flutter/material.dart';

class ClienteButton extends StatelessWidget {
  final String nome;
  final Function onPressed;
  const ClienteButton({this.nome, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return _buildClienteButton(this.nome, context);
  }

  Container _buildClienteButton(String nome, BuildContext context) {
    return Container(
      height: 64.0,
      child: FlatButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          this.onPressed();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildIcon(context, nome),
              _buildDescription(nome, context),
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

  Widget _buildDescription(String nome, BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Text(nome,
            overflow: TextOverflow.ellipsis,
            style:
                Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
      ),
    );
  }

  String getInitials(String name) {
    List<String> splitName = name.split(" ");
    if (splitName.length > 1) {
      return "${splitName[0][0]}${splitName[1][0]}".toUpperCase();
    }
    return "${name[0]}${name[1]}".toUpperCase();
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
            color: Color(0xffE9EEF6), borderRadius: BorderRadius.circular(8.0)),
        child: Center(
            child: Text(
          getInitials(nome),
          style: Theme.of(context)
              .textTheme
              .bodyText1
              .copyWith(color: Theme.of(context).accentColor, fontSize: 16.0),
        )));
  }
}
