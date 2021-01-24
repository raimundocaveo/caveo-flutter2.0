import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EmptyState extends StatelessWidget {
  final String imagePath;
  final String message;

  const EmptyState({Key key, @required this.message, this.imagePath}) : super(key: key);

  static servicos() {
    return new EmptyState(message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',);
  }

  static tributos() {
    return new EmptyState(message: 'Não há nenhum tributo disponível',);
  }

  static clientes() {
    return new EmptyState(message: 'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',);
  }

  static faturas() {
    return new EmptyState(message: 'Parece que você ainda não cadastrou nenhuma fatura. Cadastre algum fatura para começar.',);
  }

  String get emptyStateImage {
    return this.imagePath  != null ? this.imagePath : 'assets/servico-empty.png';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(bottom: 36.0, left: 36.0, right: 36.0),
          child: emptyStateImage != ''
              ? Image(
                  image: AssetImage(emptyStateImage),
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
                      text: message,
                      style: Theme.of(context).textTheme.subtitle2),
                ]),
          ),
        )
      ],
    );
  }
}
