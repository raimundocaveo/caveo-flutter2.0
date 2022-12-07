import 'package:flutter/material.dart';

import '../../features/privacy_policy/privacy_policy/privacy_policy_view.dart';
import '../../features/privacy_policy/privacy_policy/privacy_policy_view_model.dart';
import '../components/chart_filter.dart';
import '../components/default_bottom_sheet.dart';
import '../utils/localize.dart';

extension StateBottomSheetExtension on State {
  void showDefaultBottomSheet({
    bool hasDeleteButton = false,
    String? iconPath,
    bool? isDefault = false,
    void Function()? onTapConfirmButton,
    required String title,
    required String message,
    required void Function() onTapCancelButton,
  }) {
    showModalBottomSheet(
        context: context,
        enableDrag: false,
        isDismissible: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        builder: (_) {
          return DefaultBottomSheet(
            hasDeleteButton: hasDeleteButton,
            iconPath: iconPath,
            message: message,
            onTapCancelButton: onTapCancelButton,
            onTapConfirmButton: onTapConfirmButton,
            title: title,
          );
        });
  }

  void showFilterBottomSheet({
    required Function(int index) onTap,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return ChartFilter(
          onTapList: onTap,
        );
      },
    );
  }

  void showTermsOfUse({required PrivacyPolicyViewModel viewModel}) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return PrivacyPolicyView(
          viewModel: viewModel,
          icon: Icons.verified_user,
          title: Localize.instance.l10n.termsOfUsePrivacyPolicyTitle,
        );
      },
    );
  }
}
