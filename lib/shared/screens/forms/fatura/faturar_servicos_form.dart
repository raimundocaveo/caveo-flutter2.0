import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturarServicosForm extends StatefulWidget {
  final Fatura fatura;

  const FaturarServicosForm({Key key, this.fatura}) : super(key: key);

  @override
  _FaturarServicosFormState createState() => _FaturarServicosFormState();
}

class _FaturarServicosFormState extends State<FaturarServicosForm> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Lista de servicos'),
    );
  }
}
