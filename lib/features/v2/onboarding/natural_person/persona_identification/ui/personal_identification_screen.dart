import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../ui/onboarding_button_widget.dart';
import '../view_models/personal_identification_viewmodel.dart';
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
    viewModel =
        Provider.of<PersonalIdentificationViewModel>(context, listen: false);

    viewModel.selectFileCommand.addListener(_listenable);
  }

  void _listenable() {
    // if (viewModel.selectFileCommand.isFailure) {
    //   showDefaultBottomSheet(
    //     title: 'Não foi possível selecionar o arquivo',
    //     iconPath: Constants.icRedClosePath,
    //     message: 'Tente novamente mais tarde',
    //     cancelButtonLabel: 'Fechar',
    //     onTapCancelButton: Navigator.of(context).pop,
    //   );
    // }

    if (viewModel.selectFileCommand.isSuccess) {
      Navigator.of(context)
          .pushNamed('/onboarding/personal_document/validating');
    }
  }

  @override
  void dispose() {
    viewModel.selectFileCommand.removeListener(_listenable);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const PersonalDocumentScaffoldWidget(
      title: Text(
        'Envie uma foto do seu RG ou CNH para podermos confirmar sua identidade',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.2,
          letterSpacing: -0.6,
        ),
      ),
      description: Text(
        'Selecione qual documento deseja utilizar:',
        style: TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 14,
            fontWeight: FontWeight.w400),
      ),
      body: Column(
        children: [
          PersonalDocumentVerificationWidget(),
          SizedBox(height: 24),
          InkWell(
            child: Text('Não possuo nacionalidade brasileira',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                  fontSize: 14,
                  color: Color(0xFF1D4ED8),
                )),
          )
        ],
      ),
      bottomNavigation: _BottomNavigation(),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation();

  @override
  Widget build(BuildContext context) {
    final viewModel =
        Provider.of<PersonalIdentificationViewModel>(context, listen: false);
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
                  return OnboardingButtonWidget(
                    isLoading: viewModel.kycCommand.isRunning,
                    onPressed: () {
                      viewModel.kycCommand.execute();
                    },
                    text: 'Tirar foto do documento',
                  );
                }),
          ),
          const SizedBox(height: 8),
          ListenableBuilder(
            listenable: viewModel.selectFileCommand,
            builder: (_, __) {
              return SizedBox(
                width: double.infinity,
                child: OnboardingButtonWidget(
                  isLoading: viewModel.selectFileCommand.isRunning,
                  variant: ButtonVariant.secondary,
                  onPressed: () {
                    viewModel.selectFileCommand.execute();
                  },
                  text: 'Selecionar arquivo',
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
