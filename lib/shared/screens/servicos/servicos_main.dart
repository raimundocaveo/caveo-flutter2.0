import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/card_button.dart';
import '../../components/empty_state.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/servico_model.dart';
import '../../services/servico_service.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../../utils/string_utils.dart';
import '../forms/servico/servico_review.dart';
import '../forms/servico/servico_tipo_form.dart';
import 'servicos_list.dart';

class ServicosMain extends StatefulWidget {
  const ServicosMain({super.key});

  @override
  ServicosMainState createState() => ServicosMainState();
}

class ServicosMainState extends State<ServicosMain> with TickerProviderStateMixin {
  @override
  void initState() {
    CheckFunctions.logoutUserIfNotAuthenticated(context);
    EventTrigger.triggerEvent(event: Event.visualizou_servicos_listagem);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServicoTipoForm(
                  servico: Servico(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text(
          'Serviços',
          style: ApplicationTypography.appbarText,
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
          final items = snapshot.data;
          if (items!.isNotEmpty) {
            return RefreshIndicator(
              onRefresh: () async {
                service.refresh();
              },
              child: _buildServicoButtonList(items),
            );
          } else {
            return EmptyState(
              message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
              onRefresh: () async {
                service.refresh();
              },
            );
          }
        } else if (snapshot.hasError) {
          return const Center(
            child: Text(
              'Tente novamente mais tarde.',
              style: ApplicationTypography.label6sp,
            ),
          );
        } else {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <Widget>[CircularProgressIndicator()],
          );
        }
      },
    );
  }

  Widget listRecentsBuilder(ServicoService service) {
    return FutureBuilder<List<Servico>>(
        future: service.fetchRecentes(),
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            final items = snapshot.data;
            if (items!.isNotEmpty) {
              return _buildServicoRecentesList(items);
            }
          }
          return Container();
        });
  }

  Widget _buildListCard({required String title, required Widget child, bool expand = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16).copyWith(bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            child: Text(title, style: ApplicationTypography.labelBody),
          ),
          expand ? Expanded(child: child) : child
        ],
      ),
    );
  }

  Widget _buildServicoRecentesList(List<Servico> items) {
    CardButton buildItem(Servico item) => CardButton(
          icon: Icon(
            CaveoIcons.historico,
            color: Theme.of(context).colorScheme.secondary,
          ),
          labelText: item.dataFormatada,
          subtitleText: StringUtils.getTheFirstTwoWordsOfASentence(item.cliente!.name!, 2),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return ServicoReview(servico: item, enableEdit: true);
                },
              ),
            );
          },
        );

    return _buildListCard(
      title: 'Mais recente',
      expand: false,
      child: Column(
        children: items.map((e) => buildItem(e)).toList(),
      ),
    );
  }

  Widget _buildServicoButtonList(List<ServicosPorMes> items) {
    return _buildListCard(
      title: 'Serviços',
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          return CardButton(
            icon: Text(
              item.formattedMonthAbbr,
              style: ApplicationTypography.mesIcon,
            ),
            labelText: item.formattedMonth,
            subtitleText: item.formattedTotal,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServicosList(
                    filterParams: {
                      'dateEnd': item.lastDayOfMonthFormatted,
                      'dateStart': item.firstDayOfMonthFormatted,
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
