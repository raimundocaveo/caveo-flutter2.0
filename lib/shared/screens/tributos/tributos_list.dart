import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/empty_state.dart';
import '../../components/error_state.dart';
import '../../models/tributo_model.dart';
import '../../services/tributo_service.dart';
import '../../utils/gradients.dart';
import 'tributo_item_list.dart';
import 'tributo_review.dart';

class TributosList extends StatefulWidget {
  @override
  _TributosListState createState() => _TributosListState();
}

class _TributosListState extends State<TributosList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: _buildPage(context),
    );
  }

  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_impostos);
    super.initState();
  }

  Widget _appBar() {
    return AppBar(
      centerTitle: true,
      flexibleSpace: Container(
        decoration: CaveoGradients.baseGradient(context),
      ),
      title: const Text('Impostos', style: ApplicationTypography.appbarText),
    );
  }

  Widget _buildPage(BuildContext context) {
    final service = Provider.of<TributoService>(context);
    return FutureBuilder<List<Tributo>>(
      future: service.fetchLessDataBody(),
      builder: (context, AsyncSnapshot<List<Tributo>> snapshot) {
        if (snapshot.hasError) {
          return ErrorState.generic(error: snapshot.error);
        }

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final items = snapshot.data;

        if (items.isNotEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              service.refresh();
            },
            child: _buildList(items, service),
          );
        } else {
          return EmptyState(
            message: 'Não há nenhum tributo disponivel.',
            onRefresh: () async {
              service.refresh();
            },
          );
        }
      },
    );
  }

  Widget _buildList(List<Tributo> items, TributoService service) {
    final values = <Widget>[];

    for (var item in items) {
      values.add(
        TributoItemList(
            tributo: item,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => TributoReview(tributo: item)));
            }),
      );
      values.add(const Divider());
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: values.length,
        itemBuilder: (BuildContext context, int index) {
          return values[index];
        },
      ),
    );
  }
}
