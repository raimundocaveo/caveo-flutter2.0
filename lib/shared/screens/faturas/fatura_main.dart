import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/colors/application_colors.dart';
import '../../components/card_button.dart';
import '../../components/empty_state.dart';
import '../../components/rounded_button.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/fatura_model.dart';
import '../../services/fatura_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../forms/fatura/fatura_review.dart';
import '../forms/fatura/faturar_form.dart';
import '../home/main_view.dart';
import 'fatura_list.dart';

class FaturaMain extends StatefulWidget {
  const FaturaMain({Key key}) : super(key: key);

  @override
  FaturaMainState createState() => FaturaMainState();
}

class FaturaMainState extends State<FaturaMain> {
  Future fetchPorMes;
  Future fetchRecentes;

  @override
  void initState() {
    final service = Provider.of<FaturaService>(context, listen: false);
    CheckFunctions.logoutUserIfNotAuthenticated(context);
    fetchPorMes = service.fetchPorMes();
    fetchRecentes = service.fetchRecentes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const MainView(),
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
          'Notas Fiscais',
          style: TextStyles.appbarText,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          listRecentsBuilder(),
          Expanded(
            child: FutureBuilder<List<FaturasPorMes>>(
                future: fetchPorMes,
                builder: (context, AsyncSnapshot<List<FaturasPorMes>> snapshot) {
                  if (snapshot.hasData) {
                    final items = snapshot.data;
                    if (items.isNotEmpty) {
                      return RefreshIndicator(
                        onRefresh: () async {},
                        child: _buildServicoButtonList(items),
                      );
                    } else {
                      return EmptyState(
                        message:
                            'Parece que você ainda não cadastrou nenhuma fatura. Cadastre alguma fatura para começar.',
                        onRefresh: () async {},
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
                }),
          ),
        ],
      ),
      bottomNavigationBar: _buildFixedActionButton(),
    );
  }

  Widget listRecentsBuilder() {
    return FutureBuilder<List<Fatura>>(
        future: fetchRecentes,
        builder: (context, AsyncSnapshot<List<Fatura>> snapshot) {
          if (snapshot.hasData) {
            List<Fatura> items = snapshot.data;

            if (items.isNotEmpty) {
              return _buildServicoRecentesList(items);
            } else {
              return Container();
            }
          } else if (snapshot.hasError) {
            return Container();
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

  Widget _buildServicoRecentesList(List<Fatura> items) {
    final buildItem = (Fatura item) => CardButton(
          icon: Icon(
            CaveoIcons.historico,
            color: Theme.of(context).colorScheme.secondary,
          ),
          labelText: item.dataEmissaoFormatada,
          subtitleText: item.cliente.nome,
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => FaturaReview(fatura: item, enableSubmit: false)));
          },
        );
    return _buildListCard(
      context,
      title: 'Nota fiscal mais recente',
      expand: false,
      child: Column(
        children: items.take(1).map((e) => buildItem(e)).toList(),
      ),
    );
  }

  Widget _buildFixedActionButton() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.12,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05, vertical: MediaQuery.of(context).size.width * 0.05),
        child: RoundedButton(
          label: 'Faturar',
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => FaturarForm()));
          },
        ),
      ),
    );
  }

  Widget _buildServicoButtonList(List<FaturasPorMes> items) {
    return _buildListCard(
      context,
      title: 'Notas',
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          if (item.valor != 0) {
            return CardButton(
              icon: Text(
                item.formattedMonthAbbr,
                style: TextStyles.mesIcon,
              ),
              labelText: item.formattedMonth,
              trailing: Row(
                children: [
                  Text(item.formattedValor,
                      style: Theme.of(context)
                          .textTheme
                          .bodyText1
                          .copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF0090FF))),
                  const Icon(
                    Icons.chevron_right,
                    size: 24.0,
                    color: ApplicationColors.black66,
                  ),
                ],
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FaturaList(filterParams: {
                      'data_emissao_before': item.firstDayOfMonthFormatted,
                      'data_emissao_after': item.lastDayOfMonthFormatted,
                    }),
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}
