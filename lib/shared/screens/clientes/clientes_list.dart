import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../components/cliente_button.dart';
import '../../components/empty_state.dart';
import '../../models/cliente_model.dart';
import '../../repositories/query_parameters.dart';
import '../../services/cliente_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/gradients.dart';
import '../cliente_detail.dart';
import '../forms/cliente/cliente_form.dart';

class ClientesList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  const ClientesList({Key key, this.filterParams}) : super(key: key);

  @override
  ClientesListState createState() => ClientesListState();
}

class ClientesListState extends State<ClientesList> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          child: const Icon(Icons.add),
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
        title: Text('Clientes',  style: TextStyles.appbar_text,),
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
            return const Center(child: Text('FALHA'),);
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:const <Widget>[ CircularProgressIndicator()],
            );
          }
        });
  }

  void onClienteSelected(Cliente cliente) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => ClienteDetail(cliente: cliente)));
  }

  Widget buildClienteButtonList(AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => const Divider(),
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
