import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../support/styles/colors/application_colors.dart';
import '../models/myself_model.dart';
import '../services/auth_service.dart';
import '../utils/app_text_styles.dart';
import '../utils/string_utils.dart';

class UserProfileWidget extends StatefulWidget {
  final bool expanded;

  const UserProfileWidget({Key key, this.expanded}) : super(key: key);

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  Widget buildCollapsed(BuildContext context, Myself data) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            child: Icon(Icons.person_sharp, size: 35, color: ApplicationColors.blueCircleAvatar),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    RichText(
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(children: <TextSpan>[
                        const TextSpan(text: 'Olá, ', style: TextStyles.titleWelcome),
                        TextSpan(
                            text: StringUtils.getTheFirstTwoWordsOfASentence(data.firstName, 2),
                            style: TextStyles.titleName)
                      ]),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                  ],
                ),
                Text('CRM ${data.profile.crm}', style: TextStyles.titleCrm),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildExpanded(BuildContext context, Myself data) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 25,
          child: Icon(Icons.person_sharp, size: 25, color: ApplicationColors.blueCircleAvatar)
        ),
        const SizedBox(width: 16),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(children: <TextSpan>[
                    TextSpan(
                      style: TextStyles.titleName,
                      text: StringUtils.getTheFirstTwoWordsOfASentence(data.firstName, 2),
                    )
                  ]),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.keyboard_arrow_up, color: Colors.white70),
                )
              ],
            ),
            Text(
              'CRM ${data.profile.crm}',
              style: TextStyles.subtitleHero,
            ),
            Text(
              data.email,
              style: TextStyles.subtitleHero,
            ),
            Text(
              StringUtils.formatCnpj(data.empresa.numeroDocumento),
              style: TextStyles.subtitleHero,
            ),
            const Text(
              'v1.0.14',
              style: TextStyles.subtitle3,
            ),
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
            return widget.expanded ? buildExpanded(context, snapshot.data) : buildCollapsed(context, snapshot.data);
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Tente novamente mais tarde', style: TextStyles.titleName));
          }
          return const SizedBox();
        });
  }
}
