import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';

abstract class PrivacyPolicyViewModelProtocol extends ChangeNotifier {
  String get url;

  void openTermOfUser();
  bool setCheckBox(bool check);
  bool validateCheckBox(bool check);
  void didTapAcceptTermOfUser(BuildContext context);
}

class PrivacyPolicyView extends StatelessWidget {
  bool check;
  final String title;
  final IconData icon;
  final PrivacyPolicyViewModelProtocol viewModel;

  PrivacyPolicyView({
    super.key,
    this.check = false,
    required this.title,
    required this.icon,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SizedBox(
      height: 380,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon, size: 80, color: ApplicationColors.baseBlue02),
            const SizedBox(height: 8),
            Text(
              title,
              style: ApplicationTypography.poppinsMediumDarkGray(16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.link, color: ApplicationColors.lightGray02),
                const SizedBox(width: 8),
                InkWell(
                  onTap: viewModel.openTermOfUser,
                  child: Text(viewModel.url, style: ApplicationTypography.poppinsMediumLightGray02(14)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedBuilder(
                  animation: viewModel,
                  builder: (_, __) {
                    return Checkbox(
                      value: check,
                      onChanged: (value) {
                        if (value != null) check = viewModel.setCheckBox(value);
                      },
                    );
                  },
                ),
                Expanded(
                  child: Text(
                    l10n.acceptedTermsOfUsePrivacyPolicyMessage,
                    style: ApplicationTypography.poppinsMediumLightGray02(14),
                    softWrap: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            AnimatedBuilder(
                animation: viewModel,
                builder: (context, __) {
                  return RoundedButton(
                    disabled: viewModel.validateCheckBox(check),
                    label: 'Aceitar',
                    onPressed: () => viewModel.didTapAcceptTermOfUser(context),
                  );
                }),
            const SizedBox(height: 8)
          ],
        ),
      ),
    );
  }
}
