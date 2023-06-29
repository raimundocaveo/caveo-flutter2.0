import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../invoice/components/description_tile.dart';

class ServiceFormStep extends StatelessWidget {
  final String title;
  final Widget body;
  final String serviceType;
  final String clientName;
  final String serviceDate;
  final Function() onTapContinue;

  const ServiceFormStep({
    super.key,
    required this.title,
    required this.serviceType,
    required this.clientName,
    required this.serviceDate,
    required this.onTapContinue,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return DefaultNewScaffold(
      title: l10n.patientServiceTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    title,
                    style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          DescriptionTile(
                            title: serviceDate,
                            iconPath: Constants.icDotPath,
                          ),
                          const SizedBox(height: 17),
                          DescriptionTile(
                            title: clientName,
                            iconPath: Constants.icCompanyPath,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.lightBlue.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              TipoIcons.icon[serviceType],
                              size: 16,
                              color: AppColors.blueHight,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              serviceType,
                              style: AppFonts.golosTextMedium(14, AppColors.blueHight),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            body,
          ],
        ),
      ),
      floatingActionButton: RoundedButton(
        label: l10n.patientContinueInputTitle,
        onPressed: onTapContinue,
      ),
    );
  }
}
