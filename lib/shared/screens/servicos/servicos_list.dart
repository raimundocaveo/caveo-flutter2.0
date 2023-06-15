import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/services/service_type/service_type_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/empty_state.dart';
import '../../components/error_state.dart';
import '../../models/servico_model.dart';
import '../../repositories/query_parameters.dart';
import '../../services/servico_service.dart';
import '../../utils/gradients.dart';
import '../forms/servico/servico_review.dart';
import 'servico_item_list.dart';

class ServicosList extends StatefulWidget {
  late Map<String, dynamic>? filterParams;

  ServicosList({super.key, this.filterParams});

  @override
  ServicosListState createState() => ServicosListState();
}

class ServicosListState extends State<ServicosList> with TickerProviderStateMixin {
  late TabController _tabController;

  final Map<ServicoStatus, Tab> statusTabs = {
    ServicoStatus.TODOS: const Tab(text: 'Todos'),
    ServicoStatus.FATURADO: const Tab(text: 'Faturado'),
    ServicoStatus.NAO_FATURADO: const Tab(text: 'Não faturado'),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: statusTabs.values.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  //o builder referece a tela que ainda está no legado, caso
                  //precise para ver como era antes.
                  // builder: (context) => ServicoTipoForm(servico: Servico()),
                  builder: (context) => ServiceTypeView(),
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
          title: Text(
            'Serviços',
            style: AppFonts.golosTextMedium(18, AppColors.white),
          ),
          bottom: TabBar(
            controller: _tabController,
            tabs: statusTabs.values.toList(),
            onTap: _selectCurrentServiceTab,
          ),
        ),
        body: TabBarView(
            controller: _tabController,
            children: statusTabs.keys.map((ServicoStatus status) {
              return buildServiceList(context, status);
            }).toList()),
      ),
    );
  }

  void _selectCurrentServiceTab(int index) {
    final tabName = statusTabs.keys.elementAt(index).name;
    EventTrigger.triggerEvent(event: Event.visualizou_servicos, parameters: {'aba': tabName});
  }

  Widget buildServiceList(BuildContext context, ServicoStatus status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Consumer<ServicoService>(
          builder: (_, service, child) {
            return Expanded(child: listBuilder(service, status));
          },
        ),
      ],
    );
  }

  QueryParameters _prepareQueryParams(Map<String, dynamic> params) {
    params.addAll(widget.filterParams!);
    return QueryParameters(params: params);
  }

  Widget listBuilder(ServicoService service, ServicoStatus status) {
    var paramsMap = <String, dynamic>{};

    switch (status) {
      case ServicoStatus.TODOS:
        paramsMap = {'invoiceFinished': -1};
        break;
      case ServicoStatus.FATURADO:
        paramsMap = {'invoiceFinished': 1};
        break;
      case ServicoStatus.NAO_FATURADO:
        paramsMap = {'invoiceFinished': 0};
        break;
      case ServicoStatus.PREVISTO:
        paramsMap = {'invoiceFinished': -1};
        break;
      case ServicoStatus.NAO_PRESTADO:
        paramsMap = {'invoiceFinished': -1};
        break;
    }

    final params = _prepareQueryParams(paramsMap);

    return FutureBuilder<List<Servico>>(
      future: service.list(params: params),
      builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
        if (snapshot.hasData) {
          final items = service.state;
          if (items.isNotEmpty) {
            return RefreshIndicator(
              child: _buildServicoButtonList(snapshot, service),
              onRefresh: () async => service.refresh(params: params),
            );
          } else {
            return EmptyState(
              onRefresh: () async => service.refresh(params: params),
              message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
            );
          }
        } else if (snapshot.hasError) {
          return ErrorState.generic(error: snapshot.error!);
        } else {
          return const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[CircularProgressIndicator()],
          );
        }
      },
    );
  }

  Widget _buildServicoButtonList(AsyncSnapshot<List<Servico>> snapshot, ServicoService service) {
    final values = <Widget>[];

    for (var item in snapshot.data!) {
      values.add(
        ServicoItemList(
          servico: item,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServicoReview(
                  servico: item,
                  enableEdit: true,
                ),
              ),
            );
          },
        ),
      );
      values.add(const Divider());
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: values.length,
        itemBuilder: (BuildContext context, int index) {
          return values[index];
        },
      ),
    );
  }
}
