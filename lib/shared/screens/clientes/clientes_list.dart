import 'package:caveo/shared/components/cliente_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/cliente_detail.dart';
import 'package:caveo/shared/screens/forms/cliente/cliente_form.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClientesList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  ClientesList({Key key, this.filterParams}) : super(key: key);

  @override
  ClientesListState createState() => ClientesListState();
}

class ClientesListState extends State<ClientesList> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 0.0, top: 12.0),
        child: FloatingActionButton(
          child: new Icon(Icons.add),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ClienteForm()));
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
        title: Text("Clientes"),
      ),
      body: buildClienteList(context),
    );
  }

  Widget buildClienteList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Consumer<ClienteService>(
          builder: (_, service, child) {
            return Expanded(child: listBuilder(service));
          },
        ),
      ],
    );
  }

  Widget listBuilder(ClienteService service) {
    Map<String, dynamic> filterParams = {};
    QueryParameters params = QueryParameters(params: filterParams);
    return FutureBuilder<List<Cliente>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            List<Cliente> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                  onRefresh: () async {
                    await service.refresh(params: params);
                  },
                  child: buildClienteButtonList(snapshot, service));
            } else {
              return EmptyState(
                message: 'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',
                onRefresh: () async {
                  await service.refresh(params: params);
                },
              );
            }
          } else if (snapshot.hasError) {
            // return ErrorState();
            return Container();
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  void onClienteSelected(Cliente cliente) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => ClienteDetail(cliente: cliente)));
  }

  Widget buildClienteButtonList(AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    print('RODOU ESSA PARTE');
    print(snapshot.toString());
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          try {
            return ClienteButton(
              nome: service.state[index].nome,
              descricao: service.state[index].tipoPessoaDescricao,
              onPressed: () {
                onClienteSelected(service.state[index]);
              },
            );
          } catch (e) {
            return Container();
          }
        },
      ),
    );
  }
}
