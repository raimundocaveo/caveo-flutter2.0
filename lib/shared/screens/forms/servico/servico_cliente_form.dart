import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/services/tipo_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoClienteForm extends StatefulWidget {
  ServicoClienteForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoClienteFormState createState() => ServicoClienteFormState();
}

class ServicoClienteFormState extends State<ServicoClienteForm> {
  Map<String, IconData> iconMap = {
    "Plantão": CaveoIcons.plantao,
    "Convênio": CaveoIcons.convenio,
    "Particular": CaveoIcons.particular,
    "Outros": CaveoIcons.outros,
  };

  @override
  Widget build(BuildContext context) {
    String customerType =
        widget.servico.tipo.tipoPessoa == "FISICA" ? "cliente" : "hospital";
    return FormView(
      content: Consumer<TipoService>(
        builder: (_, service, child) {
          return Expanded(child: listBuilder(service));
        },
      ),
      title: "Selecione ou busque o $customerType",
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
                        return buildClienteButton(model, index);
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

  Widget buildClienteButton(TipoService model, int index) {
    return Container();
  }
}
