import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/tipo_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_cliente_form.dart';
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

  Servico servico = new Servico();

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
                  await service.refresh();
                },
                child: _buildTipoButtonList(snapshot, service),
              );
            } else {
              // return EmptyState();
              return Container();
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

  Widget _buildTipoButtonList(
      AsyncSnapshot<List<Tipo>> snapshot, TipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return TipoButton(
            icon: iconMap[service.state[index].descricao],
            tipo: service.state[index],
            onPressed: () async {
              servico.tipo = service.state[index];
              print(servico.toJson());
              await _showDatePicker(context);
            },
          );
        },
      ),
    );
  }

  _confirmTipoServico(DateTime datetime) {
    this.servico.data = datetime.toIso8601String();
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoClienteForm(servico: this.servico)));
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );
    _confirmTipoServico(datetime);
  }
}
