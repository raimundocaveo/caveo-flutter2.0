import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../features/home/home_factory.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/constants.dart';
import '../providers/home_app_provider.dart';
import '../services/auth_service.dart';
import '../utils/string_utils.dart';
import 'toast.dart';

class UserProfileWidget extends StatefulWidget {
  final Future<void> Function()? onImageUpdated;
  final String? photoUrl;
  final String? userName;
  final String? crmNumber;
  final String? cnpjNumber;

  const UserProfileWidget({
    super.key,
    this.onImageUpdated,
    this.photoUrl,
    this.userName,
    this.crmNumber,
    this.cnpjNumber,
  });

  @override
  State<UserProfileWidget> createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  final ImagePicker _picker = ImagePicker();
  String _versionNumber = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() => _versionNumber = info.version);
    }
  }

  Future<void> _pickAndUploadImage(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      maxHeight: 300,
      maxWidth: 300,
    );
    if (picked == null) return;

    final bytes = File(picked.path).readAsBytesSync();
    final base64Image = base64Encode(bytes);
    final format = picked.path.split('.').last;
    final dataUri = 'data:image/$format;base64,$base64Image';

    if (!mounted) return;
    context.pop();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      ToastAlerts().alertMessage(
        message: 'Atualizando foto de perfil...',
        showIcon: false,
      ),
    );

    if (!mounted) return;
    final newUrl = await context.read<AuthService>().photoUploud('', dataUri);

    if (!mounted) return;
    await context.read<HomeAppProvider>().updateAvatar(newUrl);

    if (!mounted) return;
    if (widget.onImageUpdated != null) {
      await widget.onImageUpdated!();
    } else {
      if (!mounted) return;
      await Navigator.pushNamedAndRemoveUntil(
        context,
        HomeFactory.route,
        ModalRoute.withName('/'),
      );
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          'Escolha uma opção',
          style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _imageOption(
              Icons.camera_alt,
              'Câmera',
              () => _pickAndUploadImage(ImageSource.camera),
            ),
            _imageOption(
              Icons.photo_library,
              'Galeria',
              () => _pickAndUploadImage(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageOption(IconData icon, String label, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Text(
            label,
            style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarUrl = context.watch<HomeAppProvider>().urlAvatarImage.isNotEmpty
        ? context.watch<HomeAppProvider>().urlAvatarImage
        : widget.photoUrl ?? '';

    final crm = context.watch<HomeAppProvider>().crmNumber.isNotEmpty
        ? context.watch<HomeAppProvider>().crmNumber
        : widget.crmNumber ?? '';

    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildAvatar(avatarUrl),
          const SizedBox(height: 16),
          Text(
            StringUtils.getTheFirstTwoWordsOfASentence(
              widget.userName ?? '',
              2,
            ),
            style: AppFonts.golosTextSemiBold(20, AppColors.whiteAlpha),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'CRM $crm',
            style: AppFonts.golosTextRegular(13, AppColors.waterGrey02),
          ),
          if ((widget.cnpjNumber ?? '').isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              StringUtils.formatCnpj(widget.cnpjNumber!),
              style: AppFonts.golosTextRegular(13, AppColors.waterGrey02),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            'v. $_versionNumber',
            style: AppFonts.golosTextRegular(12, AppColors.blueCircleAvatar),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String url) {
    return InkWell(
      onTap: _showImageSourceDialog,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: Image.network(url, fit: BoxFit.cover).image,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: ApplicationColors.blueHight, width: 3),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(4),
            child: SvgPicture.asset(Constants.icCameraPath, height: 16),
          ),
        ],
      ),
    );
  }
}
