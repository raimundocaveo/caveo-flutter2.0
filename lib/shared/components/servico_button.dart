import 'package:caveo/shared/utils/string_utils.dart';
import 'package:flutter/material.dart';

class ServicoButton extends StatelessWidget {
  final String descricao;
  final Function onPressed;
  const ServicoButton({this.descricao, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return _buildServicoButton(this.descricao, context);
  }

  Container _buildServicoButton(String descricao, BuildContext context) {
    return Container(
      height: 54.0,
      margin: EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: FlatButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.black12)),
        padding: EdgeInsets.zero,
        onPressed: () {
          this.onPressed();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(context, descricao),
              _buildDescription(descricao, context),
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

  Padding _buildDescription(String descricao, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(descricao,
          style:
              Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
    );
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
            color: Color(0xffE9EEF6), borderRadius: BorderRadius.circular(8.0)),
        child: Center(
            child: Text(
          StringUtils.getInitials(nome),
          style: Theme.of(context)
              .textTheme
              .bodyText1
              .copyWith(color: Theme.of(context).accentColor, fontSize: 16.0),
        )));
  }
}
