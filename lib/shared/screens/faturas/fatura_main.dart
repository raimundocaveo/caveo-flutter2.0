import 'package:caveo/shared/components/card_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/faturas/fatura_list.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_review.dart';
import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/services/fatura_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FaturaMain extends StatefulWidget {
  FaturaMain({Key key}) : super(key: key);

  @override
  FaturaMainState createState() => FaturaMainState();
}

class FaturaMainState extends State<FaturaMain> with TickerProviderStateMixin {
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
        title: Text("Faturar"),
      ),
      body: Consumer<FaturaService>(builder: (_, service, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: listRecentsBuilder(service)),
            Expanded(flex: 2, child: listBuilder(service)),
          ],
        );
      }),
    );
  }

  Widget listBuilder(FaturaService service) {
    return FutureBuilder<List<FaturasPorMes>>(
        future: service.fetchPorMes(),
        builder: (context, AsyncSnapshot<List<FaturasPorMes>> snapshot) {
          if (snapshot.hasData) {
            List<FaturasPorMes> items = snapshot.data;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
                },
                child: _buildServicoButtonList(items),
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

  Widget listRecentsBuilder(FaturaService service) {
    return FutureBuilder<List<Fatura>>(
        future: service.fetchRecentes(),
        builder: (context, AsyncSnapshot<List<Fatura>> snapshot) {
          if (snapshot.hasData) {
            List<Fatura> items = snapshot.data;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
                },
                child: _buildServicoRecentesList(items),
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

  Widget _buildListCard(BuildContext context, {String title, Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            child: Text(title,
                style:
                    Theme.of(context).textTheme.caption.copyWith(fontSize: 16)),
            margin: const EdgeInsets.only(bottom: 4),
          ),
          Expanded(child: child)
        ],
      ),
    );
  }

  Widget _buildServicoRecentesList(List<Fatura> items) {
    return _buildListCard(
      context,
      title: "Nota fiscal mais recente",
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          return CardButton(
            icon: Icon(
              CaveoIcons.historico,
              color: Theme.of(context).accentColor,
            ),
            labelText: item.dataEmissaoFormatada,
            subtitleText: item.cliente.nome,
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          FaturaReview(fatura: item, enableSubmit: false)));
            },
          );
        },
      ),
    );
  }

  Widget _buildServicoButtonList(List<FaturasPorMes> items) {
    return _buildListCard(
      context,
      title: "Notas",
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          return CardButton(
            labelText: item.formattedMonth,
            subtitleText: item.formattedTotal,
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FaturaList(filterParams: {
                            "data_after": item.firstDayOfMonthFormatted,
                            "data_before": item.lastDayOfMonthFormatted,
                          })));
            },
          );
        },
      ),
    );
  }
}
