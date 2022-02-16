import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/myself_model.dart';
import '../services/auth_service.dart';
import '../utils/app_text_styles.dart';

class UserProfileWidget extends StatefulWidget {
  final bool expanded;

  const UserProfileWidget({Key key, this.expanded}) : super(key: key);

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  Widget buildCollapsed(BuildContext context, Myself data) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(children: <TextSpan>[
                      TextSpan(
                          text: 'Bem vindo, ', style: TextStyles.titleWelcome),
                      TextSpan(text: data.firstName, style: TextStyles.titleName)
                    ]),
                  ),
                  Text(
                    //TODO : Verificar API
                    data.profile.crm == ' ' ? data.profile.crm : '1234/MS',
                    style: TextStyles.titleCrm,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildExpanded(BuildContext context, Myself data) {
    return Container(


      child: Column(
        children: [
          const CircleAvatar(),
          const SizedBox(width: 16.0),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(children: <TextSpan>[
                  TextSpan(text: data.firstName, style: TextStyles.titleName)
                ]),
              ),
              Text(
                data.profile.crm == ' ' ? data.profile.crm : '1234/MS' ,
                style: TextStyles.subtitleHero,
              ),
              Text(
                data.email,
                style: TextStyles.subtitleHero,
              ),
              const Divider()
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    return FutureBuilder<Myself>(
        future: authService.myself(),
        builder: (BuildContext context, AsyncSnapshot<Myself> snapshot) {
          if (snapshot.hasData) {
            return widget.expanded
                ? buildExpanded(context, snapshot.data)
                : buildCollapsed(context, snapshot.data);
          }
          if (snapshot.hasError) {
            authService.logout();
            return Center(
                child: Text('Falha API', style: TextStyles.titleName));
          }
          return SizedBox();
        });
  }
}
