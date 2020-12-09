import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/tipo_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/services/tipo_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoForm extends StatefulWidget {
  ServicoForm({Key key}) : super(key: key);

  @override
  ServicoFormState createState() => ServicoFormState();
}

class ServicoFormState extends State<ServicoForm> {
  Map<String, IconData> iconMap = {
    "Plantão": CaveoIcons.plantao,
    "Convênio": CaveoIcons.convenio,
    "Particular": CaveoIcons.particular,
    "Outros": CaveoIcons.outros,
  };

  @override
  Widget build(BuildContext context) {
    return FormView(
      content: Consumer<TipoService>(
        builder: (_, service, child) {
          return Expanded(child: listBuilder(service));
        },
      ),
      title: "Selecione o tipo de serviço",
    );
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
                      itemCount: snapshot.data.length,
                      itemBuilder: (BuildContext context, int index) {
                        return TipoButton(
                          icon: iconMap[model.state[index].descricao],
                          tipo: model.state[index],
                          onPressed: () async {
                            await _showDatePicker(context);
                          },
                        );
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

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );
    print(datetime.toString());
  }
}
