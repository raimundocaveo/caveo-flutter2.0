import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/services/di/service_factory.dart';
import '../../../features/services/service_type/service_type_view.dart';
import '../../../models/date_range.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/card_button.dart';
import '../../components/empty_state.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/servico_model.dart';
import '../../services/servico_service.dart';
import '../../utils/check_function.dart';
import '../../utils/string_utils.dart';
import '../forms/servico/servico_review.dart';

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
    return DefaultNewScaffold(
      title: 'Serviços',
      body: Consumer<ServicoService>(builder: (_, service, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            listRecentsBuilder(service),
            Expanded(child: listBuilder(service)),
          ],
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              //o builder referece a tela que ainda está no legado, caso
              //precise para ver como era antes.
              // builder: (context) => ServicoTipoForm(servico: Servico()),
              builder: (_) => ServiceTypeView(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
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
          return Center(
            child: Text(
              'Tente novamente mais tarde.',
              style: AppFonts.golosTextRegular(16, AppColors.lightGrey01),
            ),
          );
        } else {
          return const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [CircularProgressIndicator()],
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
            child: Text(title, style: AppFonts.golosTextRegular(14, AppColors.grey01)),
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
          subtitleText: StringUtils.getTheFirstTwoWordsOfASentence(item.cliente!.name, 2),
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
              style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue02),
            ),
            labelText: item.formattedMonth,
            subtitleText: item.formattedTotal,
            onPressed: () {
              Navigator.of(context).pushNamed(
                ServiceFactory.monthlyServicesRoute,
                arguments: DateRange(
                  firstDay: item.firstDayOfMonthFormatted,
                  lastDay: item.lastDayOfMonthFormatted,
                ),
              );
              // TODO: Remover [LEGADO]
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => ServicosList(
              //       filterParams: {
              //         'dateEnd': item.lastDayOfMonthFormatted,
              //         'dateStart': item.firstDayOfMonthFormatted,
              //       },
              //     ),
              //   ),
              // );
            },
          );
        },
      ),
    );
  }
}
