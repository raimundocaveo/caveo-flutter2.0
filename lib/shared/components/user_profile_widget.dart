import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserProfileWidget extends StatefulWidget {
  final bool expanded;

  UserProfileWidget({Key key, this.expanded}) : super(key: key);

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  Widget buildCollapsed(BuildContext context, Myself data) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(),
        SizedBox(width: 16.0),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                overflow: TextOverflow.ellipsis,
                text: TextSpan(children: <TextSpan>[
                  TextSpan(
                      text: "Bem-vindo, ",
                      style: Theme.of(context)
                          .textTheme
                          .headline5
                          .copyWith(color: Colors.white)),
                  TextSpan(
                      text: data.firstName,
                      style: Theme.of(context).textTheme.headline5.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white))
                ]),
              ),
              Text(
                "CRM 1234/5",
                style: Theme.of(context)
                    .textTheme
                    .bodyText2
                    .copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildExpanded(BuildContext context, Myself data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(),
        SizedBox(width: 16.0),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(children: <TextSpan>[
                TextSpan(
                    text: data.firstName,
                    style: Theme.of(context).textTheme.headline5.copyWith(
                        fontWeight: FontWeight.bold, color: Colors.white))
              ]),
            ),
            Text(
              "CRM 1234/5",
              style: Theme.of(context)
                  .textTheme
                  .bodyText2
                  .copyWith(color: Colors.white),
            ),
            Text(
              data.email,
              style: Theme.of(context)
                  .textTheme
                  .bodyText2
                  .copyWith(color: Colors.white),
            ),
            Divider()
          ],
        ),
      ],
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

          return Container();
        });
  }
}
