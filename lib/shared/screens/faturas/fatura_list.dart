import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/invoice/models/monthly_invoice_range.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/empty_state.dart';
import '../../components/error_state.dart';
import '../../models/fatura_model.dart';
import '../../repositories/query_parameters.dart';
import '../../services/fatura_service.dart';
import '../../utils/gradients.dart';
import '../forms/fatura/fatura_review.dart';
import '../forms/fatura/faturar_form.dart';
import 'fatura_item_list.dart';

// TODO: Remover todo este arquivo
class FaturaList extends StatefulWidget {
  final MonthlyInvoiceRange? filterParams;

  const FaturaList({super.key, this.filterParams});

  @override
  FaturaListState createState() => FaturaListState();
}

class FaturaListState extends State<FaturaList> with TickerProviderStateMixin {
  late TabController _tabController;

  final Map<FaturaStatus, Tab> statusTabs = {
    FaturaStatus.TODOS: const Tab(text: 'Todas'),
    FaturaStatus.FATURAMENTO_SOLICITADO: const Tab(text: 'Solicitado'),
    FaturaStatus.FATURADO: const Tab(text: 'Faturado'),
    FaturaStatus.ERRO_FATURAMENTO: const Tab(text: 'Erro no faturamento'),
    FaturaStatus.CANCELADO: const Tab(text: 'Cancelado'),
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
      length: 5,
      child: Scaffold(
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const FaturarForm()));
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
            'Faturar',
            style: AppFonts.golosTextMedium(18, AppColors.white),
          ),
          bottom: TabBar(
            controller: _tabController,
            tabs: statusTabs.values.toList(),
            onTap: _selectCurrentFaturaTab,
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: statusTabs.keys.map((FaturaStatus status) {
            return _buildFaturasList(context, status);
          }).toList(),
        ),
      ),
    );
  }

  void _selectCurrentFaturaTab(int index) {
    final tabName = statusTabs.keys.elementAt(index).name;
    EventTrigger.triggerEvent(event: Event.visualizou_notas_fiscais, parameters: {'aba': tabName});
  }

  Widget _buildFaturasList(BuildContext context, FaturaStatus status) {
    final service = Provider.of<FaturaService>(context, listen: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [Expanded(child: listBuilder(service, status))],
    );
  }

  QueryParameters _prepareQueryParams(Map<String, dynamic> params) {
    params.addAll({
      'data_emissao_before': widget.filterParams!.firstDay,
      'data_emissao_after': widget.filterParams!.lastDay,
    });
    return QueryParameters(params: params);
  }

  Widget listBuilder(FaturaService service, FaturaStatus status) {
    var paramsMap = <String, dynamic>{};

    switch (status) {
      case FaturaStatus.TODOS:
        break;
      case FaturaStatus.FATURADO:
        paramsMap = {'status': 'FATURADO'};
        break;
      case FaturaStatus.NAO_FATURADO:
        paramsMap = {'status': 'NAO_FATURADO'};
        break;
      case FaturaStatus.ERRO:
        paramsMap = {'status': 'ERROR'};
        break;
      case FaturaStatus.FATURAMENTO_SOLICITADO:
        paramsMap = {'status': 'FATURAMENTO_SOLICITADO'};
        break;
      case FaturaStatus.ERRO_FATURAMENTO:
        paramsMap = {'status': 'ERROR_FATURAMENTO'};
        break;
      case FaturaStatus.CANCELAMENTO_SOLICITADO:
        paramsMap = {'status': 'CANCELAMENTO_SOLICITADO'};
        break;
      case FaturaStatus.ERRO_CANCELAMENTO:
        paramsMap = {'status': 'ERROR_CANCELAMENTO'};
        break;
      case FaturaStatus.CANCELADO:
        paramsMap = {'status': 'CANCELADO'};
        break;
    }

    final params = _prepareQueryParams(paramsMap);

    return FutureBuilder<List<Fatura>>(
      future: service.fetchLessDataBody(params: params),
      builder: (context, AsyncSnapshot<List<Fatura>> snapshot) {
        if (snapshot.hasData) {
          final items = snapshot.data;
          if (items!.isNotEmpty) {
            return RefreshIndicator(
              onRefresh: () async {
                await service.fetchLessDataBody(params: params);
                setState(() {});
              },
              child: _buildServicoButtonList(snapshot, items),
            );
          } else {
            return EmptyState(
              message: 'Parece que você ainda não cadastrou nenhuma fatura. Cadastre algum fatura para começar.',
              onRefresh: () async {
                service.refresh(params: params);
              },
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

  Widget _buildServicoButtonList(AsyncSnapshot<List<Fatura>> snapshot, List<Fatura> itens) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data!.length,
        itemBuilder: (BuildContext context, int index) {
          return FaturaItemList(
            fatura: itens[index],
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FaturaReview(
                    fatura: itens[index],
                    enableSubmit: false,
                  ),
                ),
              ).whenComplete(() {
                setState(() {});
              });
            },
          );
        },
      ),
    );
  }
}
