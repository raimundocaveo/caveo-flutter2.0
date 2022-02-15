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
    return Container(
      width: MediaQuery.of(context).size.width,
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
                        text: 'Bem vindo, ', style: TextStyles.title_welcome),
                    TextSpan(text: data.firstName, style: TextStyles.title_name)
                  ]),
                ),
                Text(
                  //TODO : Verificar API
                  data.profile.crm == ' ' ? data.profile.crm : '1234/MS',
                  style: TextStyles.title_crm,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildExpanded(BuildContext context, Myself data) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height/6,

      child: Column(
        children: [
          const CircleAvatar(),
          const SizedBox(width: 16.0),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(children: <TextSpan>[
                  TextSpan(text: data.firstName, style: TextStyles.title_name)
                ]),
              ),
              Text(
                data.profile.crm == ' ' ? data.profile.crm : '1234/MS' ,
                style: TextStyles.subtitle_hero,
              ),
              Text(
                data.email,
                style: TextStyles.subtitle_hero,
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
                child: Text('Falha API', style: TextStyles.title_name));
          }
          return SizedBox();
        });
  }
}
