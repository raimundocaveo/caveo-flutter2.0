import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EmptyState extends StatelessWidget {
  String image = '';

  _getTheme(context) async {
    Brightness brightness = Theme.of(context).brightness;
    String emptyState;
    emptyState = 'assets/servico-empty.png';

    if (emptyState != image) {
      image = emptyState;
      (context as Element).markNeedsBuild();
    }
  }

  @override
  Widget build(BuildContext context) {
    _getTheme(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(bottom: 36.0, left: 36.0, right: 36.0),
          child: image != ''
              ? Image(
                  image: AssetImage(image),
                )
              : null,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 36.0),
          child: RichText(
            textAlign: TextAlign.center,
            text: new TextSpan(
                style: new TextStyle(
                  fontSize: 14.0,
                  color: Colors.black,
                ),
                children: <TextSpan>[
                  TextSpan(
                      text:
                          'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                      style: Theme.of(context).textTheme.subtitle2),
                ]),
          ),
        )
      ],
    );
  }
}
