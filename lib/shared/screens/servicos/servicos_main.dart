import 'package:caveo/shared/components/card_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_review.dart';
import 'package:caveo/shared/screens/forms/servico/servico_tipo_form.dart';
import 'package:caveo/shared/screens/servicos/servicos_list.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicosMain extends StatefulWidget {
  ServicosMain({Key key}) : super(key: key);

  @override
  ServicosMainState createState() => ServicosMainState();
}

class ServicosMainState extends State<ServicosMain> with TickerProviderStateMixin {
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Consumer<ServicoService>(
            builder: (_, service, child) {
              return Expanded(child: listBuilder(service));
            },
          ),
        ],
      ),
    );
  }

  Widget listBuilder(ServicoService service) {
    return FutureBuilder<List<ServicosPorMes>>(
        future: service.fetchPorMes(),
        builder: (context, AsyncSnapshot<List<ServicosPorMes>> snapshot) {
          if (snapshot.hasData) {
            List<Servico> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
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

  Widget _buildServicoButtonList(AsyncSnapshot<List<ServicosPorMes>> snapshot, ServicoService service) {
    List<ServicosPorMes> items = snapshot.data;
    
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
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
                      builder: (context) => ServicosList(
                        filterParams: {
                          "data_after": item.firstDayOfMonthFormatted,
                          "data_before": item.lastDayOfMonthFormatted,
                        }
                      )));
            },
          );
        },
      ),
    );
  }
}
