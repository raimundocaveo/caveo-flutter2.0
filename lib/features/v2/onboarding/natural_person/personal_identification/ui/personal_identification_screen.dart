import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../view_models/personal_identification_viewmodel.dart';
import 'digital_driver_license_bottom_sheet.dart';
import 'personal_document_scaffold_widget.dart';
import 'personal_document_verification_widget.dart';

class PersonalIdentificationScreen extends StatefulWidget {
  const PersonalIdentificationScreen({super.key});

  @override
  State<PersonalIdentificationScreen> createState() =>
      _PersonalIdentificationScreenState();
}

class _PersonalIdentificationScreenState
    extends State<PersonalIdentificationScreen> {
  late PersonalIdentificationViewModel viewModel;

  @override
  void initState() {
    super.initState();
    MixPanelEventAnalytics().trackEvent(Event.visualizou_enviar_documentacao.name);

    viewModel =
        Provider.of<PersonalIdentificationViewModel>(context, listen: false);

    viewModel.selectFileCommand.addListener(_listenable);
    viewModel.kycCommand.addListener(_listenableOCR);
  }

  void _listenable() {
    if (viewModel.selectFileCommand.isSuccess) {
      Navigator.of(context)
          .pushNamed('/onboarding/personal_document/validating');
    }
  }

  void _listenableOCR() {
    if (viewModel.kycCommand.isSuccess) {
      Navigator.of(context)
          .pushNamed('/onboarding/personal_document/validating/success');
    }

    if (viewModel.kycCommand.isFailure) {
      EventTrigger.triggerEvent(event: Event.visualizou_modal_documento_erro);
      showDefaultBottomSheet(
        title: 'Falha ao validar o documento',
        iconPath: Constants.icRedClosePath,
        message: 'Houve um erro ao validar o documento. Tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
      );
    }
  }

  @override
  void dispose() {
    viewModel.selectFileCommand.removeListener(_listenable);
    viewModel.kycCommand.removeListener(_listenableOCR);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PersonalDocumentScaffoldWidget(
      title: Text(
        'Envie uma foto do seu RG ou CNH para podermos confirmar sua identidade',
        style: Tokens.typography.heading01Bold.copyWith(
          color: Tokens.colors.neutralDark.s500,
          height: 1.2,
          letterSpacing: -0.6,
        ),
      ),
      description: Text(
        'Selecione qual documento deseja utilizar:',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutralDark.s500,
        ),
      ),
      body: const Column(
        children: [
          PersonalDocumentVerificationWidget(),
          SizedBox(height: 24),
        ],
      ),
      bottomNavigation: const _BottomNavigation(),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalIdentificationViewModel>();
    return SafeArea(
      minimum: const EdgeInsets.only(right: 16, left: 16, bottom: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: ListenableBuilder(
                listenable: viewModel.kycCommand,
                builder: (context, snapshot) {
                  return ButtonWidget(
                    isLoading: viewModel.kycCommand.isRunning,
                    onPressed: () {
                      viewModel.kycCommand.execute();
                    },
                    text: 'Tirar foto do documento',
                  );
                }),
          ),
          const SizedBox(height: 8),
          viewModel.isIdCard
              ? const SizedBox.shrink()
              : ListenableBuilder(
                  listenable: viewModel.selectFileCommand,
                  builder: (_, __) {
                    return SizedBox(
                      width: double.infinity,
                      child: ButtonWidget(
                        isLoading: viewModel.selectFileCommand.isRunning,
                        isFill: false,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) {
                              return const DigitalDriverLicenseBottomSheet();
                            },
                          );
                        },
                        text: 'Selecionar arquivo',
                      ),
                    );
                  },
                )
        ],
      ),
    );
  }
}
