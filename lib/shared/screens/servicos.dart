import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';

class Servicos extends StatefulWidget {
  Servicos({Key key}) : super(key: key);

  @override
  ServicosState createState() => ServicosState();
}

class ServicosState extends State<Servicos> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: 0.0, top: 12.0),
          child: FloatingActionButton(
            child: new Icon(Icons.add),
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => ServicoTipoForm()));
            },
          ),
        ),
        appBar: AppBar(
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CaveoGradients.baseGradient(context),
          ),
          actions: <Widget>[
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
                color: Colors.white,
              ),
            ),
          ],
          title: Text("Serviços"),
        ),
        body: Container());
  }
}
