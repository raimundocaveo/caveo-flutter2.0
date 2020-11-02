import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/services/tipo_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoForm extends StatefulWidget {
  ServicoForm({Key key}) : super(key: key);

  @override
  ServicoFormState createState() => ServicoFormState();
}

class ServicoFormState extends State<ServicoForm>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CaveoGradients.baseGradient(context),
          ),
          title: Text("Serviços"),
        ),
        body: Column(
          children: [
            Text("Selecione o tipo de serviço"),
            Consumer<TipoService>(
              builder: (_, service, child) {
                return listBuilder(service);
              },
            )
          ],
        ));
  }

  Widget listBuilder(TipoService service) {
    return FutureBuilder<List<Tipo>>(
        future: service.list(),
        builder: (context, AsyncSnapshot<List<Tipo>> snapshot) {
          if (snapshot.hasData) {
            List<Tipo> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.fetch();
                },
                child: Consumer<TipoService>(
                  builder: (context, model, child) {
                    print(model.state);
                    return ListView.builder(
                      padding: EdgeInsets.only(top: 16.0),
                      itemCount: snapshot.data.length,
                      itemBuilder: (BuildContext context, int index) {
                        // return CategoryListRow(model.state, index, service);
                        return Text(model.state[index].descricao);
                      },
                    );
                  },
                ),
              );
            } else {
              // return EmptyState();
              return Container();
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
}
