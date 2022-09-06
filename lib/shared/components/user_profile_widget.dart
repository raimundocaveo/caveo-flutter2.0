import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';
import '../models/myself_model.dart';
import '../providers/home_app_provider.dart';
import '../screens/home/main_view.dart';
import '../services/auth_service.dart';
import '../utils/string_utils.dart';
import 'toast.dart';

class UserProfileWidget extends StatefulWidget {
  final bool expanded;

  const UserProfileWidget({Key key, this.expanded}) : super(key: key);

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  final ImagePicker _picker = ImagePicker();
  String _versionNumber = '';
  XFile image;

  @override
  void initState() {
    if (widget.expanded) {
      getVersionNumber();
    }
    super.initState();
  }

  Widget _iconProfileWidget({String urlImage}) {
    return CircleAvatar(radius: 25, backgroundImage: Image.network(selectUrlAvatar(urlImage)).image);
  }

  String selectUrlAvatar(String urlImage) {
    if (context.read<HomeAppProvider>().urlAvatarImage == '') {
      return urlImage;
    }
    return context.read<HomeAppProvider>().urlAvatarImage;
  }

  String selectCrmNumber(String crmNumber) {
    if (context.read<HomeAppProvider>().crmNumber == '') {
      return crmNumber;
    }
    return context.read<HomeAppProvider>().crmNumber;
  }

  Widget buildCollapsed(BuildContext context, Myself data) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconProfileWidget(urlImage: data.avatarUrl),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    RichText(
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        children: <TextSpan>[
                          const TextSpan(
                            text: 'Olá, ',
                            style: ApplicationTypography.titleWelcome,
                          ),
                          TextSpan(
                            style: ApplicationTypography.titleName,
                            text: StringUtils.getTheFirstTwoWordsOfASentence(data.name, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                  ],
                ),
                Text(
                  'CRM ${selectCrmNumber(data.crm)}',
                  style: ApplicationTypography.titleCrm,
                ),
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
        _iconPhotoToUserWidget(data.avatarUrl),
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
                      style: ApplicationTypography.titleName,
                      text: StringUtils.getTheFirstTwoWordsOfASentence(data.name, 2),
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
              'CRM ${selectCrmNumber(data.crm)}',
              style: ApplicationTypography.subtitleHero,
            ),
            Text(
              data.email,
              style: ApplicationTypography.subtitleHero,
            ),
            _enterpriseCNPJWidget(data),
            Text(
              'v. $_versionNumber ',
              style: ApplicationTypography.subtitle3,
            ),
          ],
        ),
      ],
    );
  }

  void getVersionNumber() {
    PackageInfo.fromPlatform().then((info) {
      if (mounted) {
        setState(() => _versionNumber = info.version);
      }
    });
  }

  Widget _enterpriseCNPJWidget(Myself myself) {
    if (myself.enterprises?.isEmpty ?? true) return const SizedBox();

    return Text(
      StringUtils.formatCnpj(myself.enterprises.first.documentNumber),
      style: ApplicationTypography.subtitleHero,
    );
  }

  Future<void> _imageToBase64(XFile file) async {
    final filePath = File(file.path);
    final bytes = filePath.readAsBytesSync();
    final b64 = base64.encode(bytes);
    final format = filePath.path.split('/').last.split('.').last;
    final struct = 'data:image/$format;base64,$b64';

    Navigator.pop(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(ToastAlerts().alertMessage(message: 'Atualizando foto de perfil...', showIcon: false));

    final newUrl = await context.read<AuthService>().photoUploud('', struct);

    await Provider.of<HomeAppProvider>(context, listen: false).updateAvatar(newUrl).then((value) {
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const MainView()), (r) => r.isFirst);
    });
  }

  Widget _iconPhotoToUserWidget(String urlImage) {
    return InkWell(
      onTap: () {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Escolha uma opção', style: ApplicationTypography.titleLogin),
                content: Column(mainAxisSize: MainAxisSize.min, children: [
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.camera, maxHeight: 300, maxWidth: 300);
                      if (image != null) await _imageToBase64(image);
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.camera_alt),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'Camêra',
                          style: ApplicationTypography.titleLogin,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 300, maxHeight: 300);
                      if (image != null) await _imageToBase64(image);
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.photo_library_rounded),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'Galeria',
                          style: ApplicationTypography.titleLogin,
                        ),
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
            radius: 35,
            backgroundImage: Image.network(selectUrlAvatar(urlImage)).image,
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
          return const Center(child: Text('Tente novamente mais tarde', style: ApplicationTypography.titleName));
        }
        return const SizedBox();
      },
    );
  }
}
