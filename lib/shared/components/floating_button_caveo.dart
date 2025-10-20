import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';
import '../icons/caveo_icons_icons.dart';
import '../models/myself_model.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../utils/check_function.dart';
import 'main_actions.dart';

class FloatingButtonCaveo extends StatefulWidget {
  final double cadastralStatus;
  final BusinessProfile businessProfile;
  final VoidCallback showDialog;
  const FloatingButtonCaveo({
    super.key,
    required this.businessProfile,
    required this.cadastralStatus,
    required this.showDialog,
  });

  @override
  State<FloatingButtonCaveo> createState() => _FloatingButtonCaveoState();
}

class _FloatingButtonCaveoState extends State<FloatingButtonCaveo> {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      backgroundColor: ApplicationColors.blueHight.withValues(alpha: 0.95),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: ApplicationColors.transparent,
          elevation: 32,
          builder: (BuildContext bottomSheetContext) {
            return MainActions(
              itens: [
                ActionMenu(
                  label: 'OCR Qitech',
                  icon: CaveoIcons.logo,
                  callback: () async {
                    // Capturar o contexto antes da operação assíncrona
                    final navigationContext = bottomSheetContext;
                    await Navigator.of(navigationContext)
                        .pushNamed('/ocr_qitech');
                  },
                ),
                ActionMenu(
                  label: 'Emitir nota fiscal',
                  icon: CaveoIcons.money,
                  callback: () async {
                    const companyIsReady = 6;
                    // Capturar o contexto antes da operação assíncrona
                    final navigationContext = bottomSheetContext;

                    final hasCompanySet =
                        await CheckFunctions.checkHasCompany(navigationContext);

                    // Verificar se o widget ainda está montado após a operação assíncrona
                    if (!navigationContext.mounted) return;

                    if (!hasCompanySet) {
                      await Navigator.pushReplacement(
                        navigationContext,
                        MaterialPageRoute(builder: (_) => const CompanyForm()),
                      );
                      return;
                    } else if (widget.cadastralStatus == companyIsReady ||
                        widget.businessProfile ==
                            BusinessProfile.accountingExchange) {
                      await Navigator.pushNamed(
                          navigationContext, '/invoice_list');
                      if (!mounted) return;
                      return;
                    }

                    // Verificar se ainda está montado antes de chamar showDialog
                    if (mounted) {
                      widget.showDialog();
                    }
                  },
                ),
              ],
            );
          },
        );
      },
      child: const Icon(
        CaveoIcons.logo,
        color: ApplicationColors.greenMainButton02,
      ),
    );
  }
}
