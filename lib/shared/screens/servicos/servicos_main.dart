import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../components/card_button.dart';
import '../../components/empty_state.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/servico_model.dart';
import '../../services/servico_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../../utils/string_utils.dart';
import '../forms/servico/servico_review.dart';
import '../forms/servico/servico_tipo_form.dart';
import '../home/main_view.dart';
import 'servicos_list.dart';

class ServicosMain extends StatefulWidget {
  ServicosMain({Key key}) : super(key: key);

  @override
  ServicosMainState createState() => ServicosMainState();
}

class ServicosMainState extends State<ServicosMain> with TickerProviderStateMixin {
  @override
  void initState() {
    CheckFunctions.logoutUserIfNotAuthenticated(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 0.0, top: 12.0),
        child: FloatingActionButton(
          child: const Icon(Icons.add),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoTipoForm()));
          },
        ),
      ),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => MainView(),
              ),
            );
          },
          icon: const Icon(
            Icons.chevron_left_outlined,
            size: 40,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text(
          'Serviços',
          style: TextStyles.appbarText,
        ),
      ),
      body: Consumer<ServicoService>(builder: (_, service, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            listRecentsBuilder(service),
            Expanded(child: listBuilder(service)),
          ],
        );
      }),
    );
  }

  Widget listBuilder(ServicoService service) {
    return FutureBuilder<List<ServicosPorMes>>(
        future: service.fetchPorMes(),
        builder: (context, AsyncSnapshot<List<ServicosPorMes>> snapshot) {
          if (snapshot.hasData) {
            List<ServicosPorMes> items = snapshot.data;
            if (items.isNotEmpty) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
                },
                child: _buildServicoButtonList(items),
              );
            } else {
              return EmptyState(
                message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                onRefresh: () async {
                  await service.refresh();
                },
              );
            }
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Tente novamente mais tarde.',
                style: TextStyles.label6sp,
              ),
            );
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  Widget listRecentsBuilder(ServicoService service) {
    return FutureBuilder<List<Servico>>(
        future: service.fetchRecentes(),
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            List<Servico> items = snapshot.data;
            if (items.isNotEmpty) {
              return _buildServicoRecentesList(items);
            }
          }
          return Container();
        });
  }

  Widget _buildListCard(BuildContext context, {String title, Widget child, bool expand = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16).copyWith(bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            child: Text(title, style: TextStyles.labelBody),
            margin: const EdgeInsets.only(bottom: 4),
          ),
          expand ? Expanded(child: child) : child
        ],
      ),
    );
  }

  Widget _buildServicoRecentesList(List<Servico> items) {
    final buildItem = (Servico item) => CardButton(
          icon: Icon(
            CaveoIcons.historico,
            color: Theme.of(context).colorScheme.secondary,
          ),
          labelText: item.dataFormatada,
          subtitleText: StringUtils.getTheFirstTwoWordsOfASentence(item.cliente?.nome, 2),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => ServicoReview(servico: item, enableSubmit: false)));
          },
        );

    return _buildListCard(
      context,
      title: 'Mais recente',
      expand: false,
      child: Column(
        children: items.map((e) => buildItem(e)).toList(),
      ),
    );
  }

  Widget _buildServicoButtonList(List<ServicosPorMes> items) {
    return _buildListCard(
      context,
      title: 'Serviços',
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          return CardButton(
            icon: Text(
              item.formattedMonthAbbr,
              style: TextStyles.mesIcon,
            ),
            labelText: item.formattedMonth,
            subtitleText: item.formattedTotal,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServicosList(filterParams: {
                    'data_before': item.firstDayOfMonthFormatted,
                    'data_after': item.lastDayOfMonthFormatted,
                  }),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
