import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../features/home/home_factory.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/constants.dart';
import '../models/myself_model.dart';
import '../providers/home_app_provider.dart';
import '../services/auth_service.dart';
import '../utils/string_utils.dart';
import 'toast.dart';

class UserProfileWidget extends StatefulWidget {
  final bool expanded;
  final Future<Myself>? data;
  final String? photoUrl;
  final String? userName;
  final String? crmNumber;
  final String? cnpjNumber;

  const UserProfileWidget({
    super.key,
    required this.expanded,
    this.data,
    this.photoUrl,
    this.userName,
    this.crmNumber,
    this.cnpjNumber,
  });

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  final ImagePicker _picker = ImagePicker();
  String _versionNumber = '';
  XFile? image;
  Myself newData = Myself();

  @override
  void initState() {
    if (widget.expanded) {
      getVersionNumber();
    }

    widget.data?.then((value) {
      setState(() {
        newData = value;
      });
    });
    super.initState();
  }

  Widget _iconProfileWidget({required String urlImage}) {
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

  Widget _buildCollapsed(Myself data) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconProfileWidget(urlImage: data.avatarUrl ?? ''),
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
                          TextSpan(
                            text: 'Olá, ',
                            style: AppFonts.golosTextRegular(20, AppColors.whiteAlpha),
                          ),
                          TextSpan(
                            style: AppFonts.golosTextSemiBold(20, AppColors.whiteAlpha),
                            text: StringUtils.getTheFirstTwoWordsOfASentence(data.name ?? '', 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                  ],
                ),
                Text(
                  'CRM ${selectCrmNumber(data.crm ?? '')}',
                  style: AppFonts.golosTextRegular(13, AppColors.blueCircleAvatar),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpanded() {
    return Column(
      children: [
        _iconPhotoToUserWidget(widget.photoUrl ?? ''),
        const SizedBox(height: 12),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(children: [
                TextSpan(
                  style: AppFonts.golosTextSemiBold(20, AppColors.whiteAlpha),
                  text: StringUtils.getTheFirstTwoWordsOfASentence(widget.userName ?? '', 2),
                )
              ]),
            ),
            const SizedBox(height: 4),
            Text(
              'CRM ${selectCrmNumber(widget.crmNumber ?? '')}',
              style: AppFonts.golosTextRegular(13, AppColors.waterGrey02),
            ),
            const SizedBox(height: 4),
            _enterpriseCNPJWidget(widget.cnpjNumber ?? ''),
            Text(
              'v. $_versionNumber ',
              style: AppFonts.golosTextRegular(12, AppColors.blueCircleAvatar),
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

  Widget _enterpriseCNPJWidget(String documentNumber) {
    if (documentNumber.isEmpty) return const SizedBox();

    return Text(
      StringUtils.formatCnpj(documentNumber),
      style: AppFonts.golosTextRegular(13, AppColors.waterGrey02),
    );
  }

  Future<void> _imageToBase64(XFile file) async {
    final filePath = File(file.path);
    final bytes = filePath.readAsBytesSync();
    final b64 = base64.encode(bytes);
    final format = filePath.path.split('/').last.split('.').last;
    final struct = 'data:image/$format;base64,$b64';

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      ToastAlerts().alertMessage(message: 'Atualizando foto de perfil...', showIcon: false),
    );

    final newUrl = await context.read<AuthService>().photoUploud('', struct);

    await Provider.of<HomeAppProvider>(context, listen: false).updateAvatar(newUrl).then(
      (value) {
        Navigator.pushNamedAndRemoveUntil(context, HomeFactory.route, ModalRoute.withName('/'));
      },
    );
  }

  Widget _iconPhotoToUserWidget(String urlImage) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(
              title: Text('Escolha uma opção', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.camera, maxHeight: 300, maxWidth: 300);
                      await _imageToBase64(image!);
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.camera_alt),
                        const SizedBox(width: 10),
                        Text('Câmera', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      image = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 300, maxHeight: 300);
                      await _imageToBase64(image!);
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.photo_library_rounded),
                        const SizedBox(width: 10),
                        Text('Galeria', style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: Image.network(selectUrlAvatar(urlImage)).image,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: ApplicationColors.blueHight, width: 4),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              Constants.icCameraPath,
              height: 16,
            ),
          )
        ],
      ),
    );
  }

  Widget _headerWidget(Myself data) {
    if (widget.expanded) return _buildExpanded();

    return _buildCollapsed(data);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: _headerWidget(newData));
  }
}
