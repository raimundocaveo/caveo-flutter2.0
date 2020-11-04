import 'package:caveo/shared/icons/caveo_icons_icons.dart';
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

class ServicoFormState extends State<ServicoForm> {
  Map<String, IconData> iconMap = {
    "Plantão": CaveoIcons.plantao,
    "Convênio": CaveoIcons.convenio,
    "Particular": CaveoIcons.particular,
    "Outros": CaveoIcons.outros,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Container(
          height: 120.0,
          child: AppBar(
            centerTitle: true,
            flexibleSpace: Container(
              decoration: CaveoGradients.baseGradient(context),
            ),
            title: Text("Serviços"),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 80.0),
          decoration: _buildViewContainerDecoration(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 36.0,
                  left: 24.0,
                  right: 24.0,
                ),
                child: Text(
                  "Selecione o tipo de serviço",
                  style: Theme.of(context)
                      .textTheme
                      .headline6
                      .copyWith(fontSize: 18.0),
                ),
              ),
              Consumer<TipoService>(
                builder: (_, service, child) {
                  return Expanded(child: listBuilder(service));
                },
              )
            ],
          ),
        ),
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
                      itemCount: snapshot.data.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _buildTipoButton(model, index, context);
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

  Container _buildTipoButton(
      TipoService model, int index, BuildContext context) {
    return Container(
      height: 72.0,
      margin: EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: FlatButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.black12)),
        padding: EdgeInsets.zero,
        onPressed: () {},
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              Container(
                width: 52.0,
                height: 52.0,
                decoration: BoxDecoration(
                    color: Color(0xffE9EEF6),
                    borderRadius: BorderRadius.circular(8.0)),
                child: Icon(
                  iconMap[model.state[index].descricao],
                  size: 26.0,
                  color: Theme.of(context).accentColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(model.state[index].descricao,
                    style: Theme.of(context)
                        .textTheme
                        .bodyText1
                        .copyWith(fontSize: 16.0)),
              ),
              Spacer(),
              Icon(
                Icons.chevron_right,
                size: 24.0,
                color: Colors.black26,
              )
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        ));
  }

  BoxDecoration _buildTileDecoration() {
    return BoxDecoration(
        border: Border.all(width: 0.5, color: Colors.black26),
        borderRadius: BorderRadius.circular(8.0));
  }
}
