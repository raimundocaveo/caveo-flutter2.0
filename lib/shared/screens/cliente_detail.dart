import 'package:caveo/shared/components/detail_row.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/utils/cnpj.dart';
import 'package:caveo/shared/utils/cpf.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClienteDetail extends StatefulWidget {
  final Cliente cliente;
  ClienteDetail({Key key, @required this.cliente}) : super(key: key);

  @override
  ClienteDetailState createState() => ClienteDetailState();
}

class ClienteDetailState extends State<ClienteDetail> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    ClienteService service = Provider.of<ClienteService>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              deleteConfirmationDialog(context, service);
            },
            icon: Icon(
              Icons.delete,
              color: Colors.white,
            ),
          ),
        ],
        title: Text(widget.cliente.nome),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16.0, left: 8.0, right: 8.0),
        child: Column(children: _getDetailItems()),
      ),
    );
  }

  deleteConfirmationDialog(BuildContext context, ClienteService service) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: new Text("Apagar cliente"),
          content: new Text("Deseja apagar o cliente?"),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(primary: Colors.black),
              child: Text("Cancelar"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(primary: Colors.black),
              child: Text("Confirmar"),
              onPressed: () async {
                Navigator.of(context).pop();
                _deleteCliente(service);
              },
            ),
          ],
        );
      },
    );
  }

  _deleteCliente(ClienteService service) async {
    await service.delete(widget.cliente.id);

    Map<String, dynamic> filterParams = {};
    QueryParameters params = QueryParameters(params: filterParams);
    service.refresh(params: params);

    await Future.delayed(Duration(seconds: 1));

    Navigator.of(context).pop();
  }

  List<Widget> _getDetailItems() {
    return [
      {
        "title": "Nome",
        "body": widget.cliente.nome,
        "icon": Icons.person,
      },
      {
        "title": "Nome fantasia",
        "body": widget.cliente.fantasia,
        "icon": Icons.person,
      },
      {
        "title": "Endereço",
        "body": widget.cliente.endereco(),
        "icon": Icons.location_pin,
      },
      {
        "title": "Telefone",
        "body": widget.cliente.telefone ?? widget.cliente.celular,
        "icon": Icons.phone,
      },
      {
        "title": "Telefone do financeiro",
        "body": widget.cliente.financeiroTelefone,
        "icon": Icons.phone,
      },
      {
        "title": "Email",
        "body": widget.cliente.email,
        "icon": Icons.email,
      },
      {
        "title": "Email do financeiro",
        "body": widget.cliente.financeiroEmail,
        "icon": Icons.email,
      },
      {
        "title": widget.cliente.tipoPessoa == "JURIDICA" ? "CNPJ" : "CPF",
        "body": widget.cliente.tipoPessoa == "JURIDICA" ? CNPJ.format(widget.cliente.numeroDocumento) : CPF.format(widget.cliente.numeroDocumento),
        "icon": Icons.receipt
      },
      {
        "title": "Inscricão estadual",
        "body": widget.cliente.inscricaoEstadual,
        "icon": Icons.receipt,
      },
      {
        "title": "Inscrição municipal",
        "body": widget.cliente.inscricaoMunicipal,
        "icon": Icons.receipt,
      },
    ]
        .map(
          (e) => (e['body'] == "" || e['body'] == null
              ? Container()
              : DetailRow(
                  title: e['title'],
                  body: e['body'],
                  icon: e['icon'],
                )),
        )
        .toList();
  }
}
