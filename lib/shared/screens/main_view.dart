import 'package:caveo/shared/screens/tributos/tributos_list.dart';
import 'package:caveo/shared/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/bottom_appbar_caveo.dart';
import '../components/floating_button_caveo.dart';
import '../components/taxes_counter_widget.dart';
import '../components/user_profile_widget.dart';
import '../icons/caveo_icons_icons.dart';
import '../routes/app_routes.dart';
import '../services/tributo_service.dart';
import '../utils/check_function.dart';
import 'faturamento/faturamento_dashboard_card.dart';
import 'faturas/fatura_main.dart';
import 'forms/empresa/empresa_form.dart';
import 'servicos/servicos_main.dart';

class MainView extends StatefulWidget {
  const MainView({Key key}) : super(key: key);

  @override
  MainViewState createState() => MainViewState();
}

class MainViewState extends State<MainView> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xffE9EEF6),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingButtonCaveo(),
        body: _homeScaffoldBody(context),
        bottomNavigationBar: BottomAppBarCaveo(
          setMain: true,
        ));
  }

  Widget _homeScaffoldBody(BuildContext context) {
    return Stack(
      children: [
        Container(color: Color(0xffF8F9F9),height: double.infinity),
        _buildGradientBackground(context),
        Column(children: [
          Expanded(
            child: Container(
              padding:  EdgeInsets.only(left: 24.0, right: 24.0, top: MediaQuery.of(context).padding.top + 5, bottom: 30 ),
              child: Column(
                children: [
                  buildUserRow(context),
                  const SizedBox(height: 5.0),
                  Expanded(flex : 2,child: buildGraphCard()),
                  const SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildFunctionButton(
                          text: 'Serviços',
                          icon: CaveoIcons.servicos,
                          isReady: true,
                          onPressed: () async {
                            final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                            if (checkHasCompanySet) {
                              await Navigator.push(context, MaterialPageRoute(builder: (context) => ServicosMain()));
                            } else {
                              await Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                            }
                          }),
                      const SizedBox(width: 16.0),
                      _buildFunctionButton(
                          text: 'Faturas',
                          icon: CaveoIcons.faturar,
                          isReady: true,
                          onPressed: () async {
                            final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                            if (checkHasCompanySet) {
                              await Navigator.push(context, MaterialPageRoute(builder: (context) => FaturaMain()));
                            } else {
                              await Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                            }
                          }),
                      const SizedBox(width: 16.0),
                      _buildFunctionButton(
                        taxesCount: true,
                        text: 'Tributos',
                        icon: CaveoIcons.tributos,
                        isReady: true,
                        onPressed: () async {
                          final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                          if (checkHasCompanySet) {
                            await Navigator.push(context, MaterialPageRoute(builder: (context) => TributosList()));
                          } else {
                            await Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                          }
                        },
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ]),
      ],
    );
  }

  void _showToast(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(
          'Esta funcionalidade está sendo desenvolvida.',
          style: TextStyles.subtitleLight,
          textAlign: TextAlign.center,
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xef474a51),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget buildUserRow(BuildContext context) {
    return InkWell(
      child: UserProfileWidget(expanded: false),
      onTap: () {
        CheckFunctions.logoutUserIfNotAuthenticated(context);
        Navigator.pushNamed(context, AppRoutes.menu);
      },
    );
  }

  Widget buildGraphCard() {
    return FaturamentoDashboardCard();
  }

  Widget _buildFunctionButton({String text, IconData icon, Function onPressed, bool taxesCount = false}) {
    return Expanded(
        child: TextButton(
      style: TextButton.styleFrom(
        primary: Theme.of(context).primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.all(0.0),
      ),
      onPressed: isReady ? onPressed : () => _showToast(context),
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            stops: [0.5, 1.0],
            colors: [
              Color(0xff12C869),
              Color(0xff65E37C),
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        icon,
                        size: 48.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  taxesCount
                      ? TaxesCounterWidget()
                      : Container(),
                ],
              ),
              const SizedBox(height: 24.0),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text(text, style: isReady ? TextStyles.subtitleLight : TextStyles.subtitleLightDisable),
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Container _buildGradientBackground(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16.0), bottomRight: Radius.circular(16.0)),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Theme.of(context).primaryColor, Theme.of(context).colorScheme.secondary],
        ),
      ),
    );
  }
}
