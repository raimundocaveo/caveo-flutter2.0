import 'package:flutter/material.dart';

import '../icons/caveo_icons_icons.dart';
import '../routes/app_routes.dart';
import '../screens/main_view.dart';
import '../utils/app_text_styles.dart';

class BottomAppBarCaveo extends StatelessWidget {
  final bool setMain;
  const BottomAppBarCaveo({Key key,this.setMain}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 20,
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
            color: Color(0xffE9EEF6),
            borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))),
        height: 72.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MaterialButton(
              onPressed: () {
                if(!setMain){
                  Navigator.pop(context);
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(
                      CaveoIcons.home,
                      color: Color(0xff78839C),
                    ),
                    Container(
                        padding: const EdgeInsets.only(top: 8.0),
                        width: 64.0,
                        child: Text(
                          'Início',
                          textAlign: TextAlign.center,
                          style: TextStyles.labelBottomBar,
                        ))
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Text(
                'Cadastrar',
                textAlign: TextAlign.center,
                style: TextStyles.labelBottomBar,
              ),
            ),
            InkWell(
              onTap: () => _showToast(context),
              child: MaterialButton(
                disabledTextColor: Colors.black12,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Icon(CaveoIcons.charts),
                      Container(
                        padding: const EdgeInsets.only(top: 8.0),
                        width: 64.0,
                        child: Text(
                          'Relatórios',
                          style: TextStyles.labelBottomBarDisable,
                          textAlign: TextAlign.center,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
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
}
