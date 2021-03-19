import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/screens/tributos/tributo_item_list.dart';
import 'package:caveo/shared/screens/tributos/tributo_review.dart';
import 'package:caveo/shared/services/tributo_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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

  Widget _appBar() {
    return AppBar(
      centerTitle: true,
      flexibleSpace: Container(
        decoration: CaveoGradients.baseGradient(context),
      ),
      actions: <Widget>[
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.search,
            color: Colors.white,
          ),
        ),
      ],
      title: Text("Tributos"),
    );
  }

  Widget _buildPage(BuildContext context) {
    final service = Provider.of<TributoService>(context);
    return FutureBuilder<List<Tributo>>(
      future: service.list(),
      builder: (context, AsyncSnapshot<List<Tributo>> snapshot) {
        if (snapshot.hasError) {
          return ErrorState.generic(error: snapshot.error);
        }

        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        final items = snapshot.data;

        if (items.length > 0) {
          return RefreshIndicator(
            onRefresh: () async {
              await service.refresh();
            },
            child: _buildList(items, service),
          );
        } else {
          return EmptyState(
            message: 'Não há nenhum tributo disponivel.',
            onRefresh: () async {
              await service.refresh();
            },
          );
        }
      },
    );
  }

  Widget _buildList(List<Tributo> items, TributoService service) {
    List<Widget> values = [];

    items.forEach((item) {
      values.add(TributoItemList(
          tributo: item,
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TributoReview(tributo: item)));
          }));
      values.add(Divider());
    });

    return Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: values.length,
          itemBuilder: (BuildContext context, int index) {
            return values[index];
          },
        ));
  }
}
