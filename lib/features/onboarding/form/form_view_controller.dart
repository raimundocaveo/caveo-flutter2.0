import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../models/finished_form_arguments.dart';
import '../onboarding_factory.dart';
import 'form_view.dart';

enum FileSource { gallery, camera, documents }

abstract class FormProtocol extends FormViewModelProtocol {
  void Function()? onTapSelectFile;
  void Function()? onTapPreviousForm;
  void Function(String error)? onFailure;
  void Function(String message, Myself profile)? onTapCloseForm;
  void Function(String imageLink)? onTapFullSizeImage;

  void formSetup();
  void selectFileSource(FileSource source);
}

class FormViewController<ViewModel extends FormProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const FormViewController({super.key, required this.viewModel});

  @override
  State<FormViewController> createState() => _FormViewControllerState();
}

class _FormViewControllerState extends State<FormViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.formSetup();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapCloseForm = (message, profile) {
      final storage = Provider.of<StorageService>(context, listen: false);

      final arguments = FinishedFormArguments(profile: profile, message: message);

      storage.setSecureValue(key: 'document_collected', value: 'true');
      Navigator.pushReplacementNamed(context, OnboardingFactory.finishedRoute, arguments: arguments);
    };

    widget.viewModel.onTapSelectFile = () {
      showSourceFileDialog(onTapSource: (FileSource source) {
        widget.viewModel.selectFileSource(source);
      });
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          context: context,
          title: l10n.alertOpsTitle,
          iconPath: Constants.icError3d,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onTapPreviousForm = () {
      Navigator.pop(context);
    };

    widget.viewModel.onTapFullSizeImage = (imageLink) {
      showDialog(
        context: context,
        builder: (_) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            child: AlertDialog(
              elevation: 0,
              contentPadding: EdgeInsets.zero,
              backgroundColor: AppColors.transparent,
              content: SizedBox(
                width: double.maxFinite,
                height: MediaQuery.of(context).size.height * 0.9,
                child: PhotoView(
                  backgroundDecoration: const BoxDecoration(color: AppColors.transparent),
                  imageProvider: NetworkImage(imageLink),
                ),
              ),
              icon: Align(
                alignment: Alignment.topRight,
                child: CloseButton(
                  color: AppColors.white,
                  onPressed: Navigator.of(context).pop,
                ),
              ),
            ),
          );
        },
      );
    };
  }
}
