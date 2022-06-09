import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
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
  final ImagePicker _picker = ImagePicker();
  XFile image;

  Widget _iconProfileWidget({String urlImage}) {
    return CircleAvatar(radius: 25, backgroundImage: Image.network(urlImage).image);
  }

  Widget buildCollapsed(BuildContext context, Myself data) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconProfileWidget(urlImage: data.profile.avatar),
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
        _iconPhotoToUserWidget(data.profile.avatar),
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

  String _imageToBase64(XFile file) {
    final filePath = File(file.path);
    final bytes = filePath.readAsBytesSync();
    print('CAMINHO DO ARQUIVO');
    print(filePath.path.split('/').last);
    final b64 = base64.encode(bytes);

    //"avatar": "data:image/png;base64,b64",
    context.read<AuthService>().photoUploud('3', b64);
    //Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> const MainView()), (r) => r.isFirst);
  }

  Widget _iconPhotoToUserWidget(String urlImage) {
    return InkWell(
      onTap: () {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Escolha uma opção', style: TextStyles.titleLogin),
                content: Column(mainAxisSize: MainAxisSize.min, children: [
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.camera, maxHeight: 700, maxWidth: 700);
                      _imageToBase64(image);
                    },
                    child:Row(
                      children: const [
                        Icon(Icons.camera_alt),
                        SizedBox(width: 10,),
                        Text('Camêra', style: TextStyles.titleLogin,),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.gallery);
                      _imageToBase64(image);
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.photo_library_rounded),
                        SizedBox(width: 10,),
                        Text('Galeria', style: TextStyles.titleLogin,),
                      ],
                    ),
                  ),
                ]),
              );
            });
      },
      child: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: Image.network(urlImage).image,
          ),
          const Icon(Icons.photo_camera, size: 15, color: ApplicationColors.backgroundColor)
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
            return widget.expanded ? buildExpanded(context, snapshot.data) : buildCollapsed(context, snapshot.data);
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Tente novamente mais tarde', style: TextStyles.titleName));
          }
          return const SizedBox();
        });
  }
}
