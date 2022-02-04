import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/servico/servico_review.dart';
import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/screens/servicos/servico_item_list.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicosList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  ServicosList({Key key, this.filterParams}) : super(key: key);

  @override
  ServicosListState createState() => ServicosListState();
}

class ServicosListState extends State<ServicosList> with TickerProviderStateMixin {
  TabController _tabController;

  final Map<ServicoStatus, Tab> statusTabs = {
    ServicoStatus.TODOS: Tab(text: "Todas"),
    ServicoStatus.FATURADO: Tab(text: "Faturado"),
    ServicoStatus.NAO_FATURADO: Tab(text: "Não faturado"),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: statusTabs.values.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          floatingActionButton: Padding(
            padding: EdgeInsets.only(bottom: 0.0, top: 12.0),
            child: FloatingActionButton(
              child: new Icon(Icons.add),
              backgroundColor: Theme.of(context).primaryColor,
              onPressed: () {
                print('RODOU O MAIS\n\n\n\n\n\n');
                Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoTipoForm()));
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
            bottom: TabBar(
              controller: _tabController,
              tabs: statusTabs.values.toList(),
            ),
          ),
          body: TabBarView(
              controller: _tabController,
              children: statusTabs.keys.map((ServicoStatus status) {
                return buildServiceList(context, status);
              }).toList()),
        ));
  }

  Widget buildServiceList(BuildContext context, ServicoStatus status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Consumer<ServicoService>(
          builder: (_, service, child) {
            return Expanded(child: listBuilder(service, status));
          },
        ),
      ],
    );
  }

  QueryParameters _prepareQueryParams(Map<String, dynamic> params) {
    params.addAll(widget.filterParams);
    return QueryParameters(params: params);
  }

  Widget listBuilder(ServicoService service, ServicoStatus status) {
    Map<String, dynamic> paramsMap = {};

    switch (status) {
      case ServicoStatus.TODOS:
        break;
      case ServicoStatus.FATURADO:
        paramsMap = {"is_faturado": true};
        break;
      case ServicoStatus.NAO_FATURADO:
        paramsMap = {"is_faturado": false};
        break;
    }

    QueryParameters params = _prepareQueryParams(paramsMap);

    return FutureBuilder<List<Servico>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            List<Servico> items = service.state;
            print('DADO: ' + snapshot.data.toString());
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh(params: params);
                },
                child: _buildServicoButtonList(snapshot, service),
              );
            } else {
              return EmptyState(
                message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                onRefresh: () async {
                  await service.refresh(params: params);
                },
              );
            }
          } else if (snapshot.hasError) {
            return ErrorState.generic(error: snapshot.error);
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  Widget _buildServicoButtonList(AsyncSnapshot<List<Servico>> snapshot, ServicoService service) {
    List<Widget> values = [];

    snapshot.data.forEach((item) {
      print('FODASE: ' + item.cliente.toString());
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
