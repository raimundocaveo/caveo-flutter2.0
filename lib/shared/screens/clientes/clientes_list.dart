import 'package:caveo/shared/components/cliente_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/servico/servico_review.dart';
import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/screens/servicos/servico_item_list.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClientesList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  ClientesList({Key key, this.filterParams}) : super(key: key);

  @override
  ClientesListState createState() => ClientesListState();
}

class ClientesListState extends State<ClientesList>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 0.0, top: 12.0),
        child: FloatingActionButton(
          child: new Icon(Icons.add),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            //TODO: adicionar cliente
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

  QueryParameters _prepareQueryParams(Map<String, dynamic> params) {
    params.addAll(widget.filterParams);
    return QueryParameters(params: params);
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
              return EmptyState.clientes();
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
    // Servico tempServico = widget.servico;
    // tempServico.cliente = cliente;
    // _confirmCliente(tempServico);
  }

  Widget buildClienteButtonList(
      AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return ClienteButton(
            nome: service.state[index].nome,
            descricao: service.state[index].tipoPessoaDescricao,
            onPressed: () {
              onClienteSelected(service.state[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildServicoButtonList(
      AsyncSnapshot<List<Servico>> snapshot, ServicoService service) {
    List<Widget> values = [];

    snapshot.data.forEach((item) {
      values.add(ServicoItemList(
          servico: item,
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ServicoReview(
                          servico: item,
                          enableSubmit: false,
                        )));
          }));
      values.add(Divider());
    });

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: values.length,
        itemBuilder: (BuildContext context, int index) {
          return values[index];
        },
      ),
    );
  }
}
