import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/faturas/fatura_item_list.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_review.dart';
import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/services/fatura_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FaturaList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  FaturaList({Key key, this.filterParams}) : super(key: key);

  @override
  FaturaListState createState() => FaturaListState();
}

class FaturaListState extends State<FaturaList> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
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
            title: Text("Faturar"),
            bottom: TabBar(
              tabs: [
                Tab(text: "Todas"),
                Tab(text: "Faturadas"),
                Tab(text: "Erro no faturamento"),
                Tab(text: "Canceladas"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _buildFaturasList(context, FaturaStatus.TODOS),
              _buildFaturasList(context, FaturaStatus.FATURADO),
              _buildFaturasList(context, FaturaStatus.NAO_FATURADO),
              _buildFaturasList(context, FaturaStatus.ERROR),
            ],
          ),
        ));
  }

  Widget _buildFaturasList(BuildContext context, FaturaStatus status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Consumer<FaturaService>(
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

  Widget listBuilder(FaturaService service, FaturaStatus status) {
    Map<String, dynamic> paramsMap = {};

    switch (status) {
      case FaturaStatus.TODOS:
        break;
      case FaturaStatus.FATURADO:
        paramsMap = {"status": "FATURADO"};
        break;
      case FaturaStatus.NAO_FATURADO:
        paramsMap = {"status": "NAO_FATURADO"};
        break;
      case FaturaStatus.ERROR:
        paramsMap = {"status": "ERROR"};
        break;
      case FaturaStatus.FATURAMENTO_SOLICITADO:
        paramsMap = {"status": "FATURAMENTO_SOLICITADO"};
        break;
      case FaturaStatus.ERROR_FATURAMENTO:
        paramsMap = {"status": "ERROR_FATURAMENTO"};
        break;
      case FaturaStatus.CANCELAMENTO_SOLICITADO:
        paramsMap = {"status": "CANCELAMENTO_SOLICITADO"};
        break;
      case FaturaStatus.ERROR_CANCELAMENTO:
        paramsMap = {"status": "ERROR_CANCELAMENTO"};
        break;
      case FaturaStatus.CANCELADO:
        paramsMap = {"status": "CANCELADO"};
        break;
    }

    QueryParameters params = _prepareQueryParams(paramsMap);

    return FutureBuilder<List<Fatura>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Fatura>> snapshot) {
          if (snapshot.hasData) {
            List<Fatura> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh(params: params);
                },
                child: _buildServicoButtonList(snapshot, service),
              );
            } else {
              return EmptyState();
            }
          } else if (snapshot.hasError) {
            print(snapshot.error);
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

  Widget _buildServicoButtonList(
      AsyncSnapshot<List<Fatura>> snapshot, FaturaService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return FaturaItemList(
              fatura: service.state[index],
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FaturaReview(
                              fatura: service.state[index],
                              enableSubmit: false,
                            )));
              });
        },
      ),
    );
  }
}
