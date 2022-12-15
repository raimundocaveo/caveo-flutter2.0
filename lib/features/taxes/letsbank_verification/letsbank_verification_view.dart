// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/constants.dart';

abstract class LetsbankVerificationViewModelProtocol with ChangeNotifier {
  String? get errorTextCode;
  void updateCode(String code);
  void didTapConfirm();
  bool get isLoading;
}

class LetsbankVerificationView<ViewModel extends LetsbankVerificationViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const LetsbankVerificationView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: const Text('Tributos'),
      ),
      body: AnimatedBuilder(
          animation: viewModel,
          builder: (context, snapshot) {
            if (viewModel.isLoading) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ApplicationColors.baseBlue01,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 90,
                    child: DefaultTextStyle(
                      style: ApplicationTypography.poppinsSemiBold(22, ApplicationColors.baseBlue01),
                      child: AnimatedTextKit(
                        repeatForever: true,
                        animatedTexts: [
                          FadeAnimatedText('Quase lá...'),
                          FadeAnimatedText('Estamos verificando...'),
                          FadeAnimatedText('Aguarde...'),
                          FadeAnimatedText('Pode levar alguns minutos...'),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: DefaultScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Align(
                      child: SvgPicture.asset(Constants.icLockerPath),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      'Digite o código enviado por SMS para aprovar sua movimentação',
                      textAlign: TextAlign.center,
                      style: ApplicationTypography.poppinsSemiBold(
                        18,
                        ApplicationColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 40),
                    AnimatedBuilder(
                      animation: viewModel,
                      builder: (_, __) {
                        return TextField(
                          onChanged: viewModel.updateCode,
                          decoration: InputDecoration(
                            hintText: 'Insira o código aqui',
                            errorStyle: ApplicationTypography.poppinsRegular(
                              14,
                              ApplicationColors.lightRed,
                            ),
                            errorText: viewModel.errorTextCode,
                          ),
                          style: ApplicationTypography.poppinsRegular(
                            18,
                            ApplicationColors.lightGray02,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(
                            child: Text(
                              '*Código expira em ',
                              style: ApplicationTypography.poppinsRegular(
                                14,
                                ApplicationColors.baseBlue01,
                              ),
                            ),
                          ),
                          WidgetSpan(
                            child: CounterDown(
                              onTap: () {},
                            ),
                          ),
                          WidgetSpan(
                            child: Text(
                              ' minutos',
                              style: ApplicationTypography.poppinsRegular(
                                14,
                                ApplicationColors.baseBlue01,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Spacer(),
                    SafeArea(
                      child: RoundedButton(
                        label: 'Confirmar pagamento',
                        onPressed: viewModel.didTapConfirm,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          }),
    );
  }
}

class CounterDown extends StatefulWidget {
  final VoidCallback onTap;

  const CounterDown({
    Key? key,
    required this.onTap,
  }) : super(key: key);

  @override
  State<CounterDown> createState() => _CounterDownState();
}

class _CounterDownState extends State<CounterDown> {
  late Timer time;
  var segundos = 59;
  var count = 0;
  var minutos = 4;

  @override
  void initState() {
    counter();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();

    time.cancel();
  }

  void counter() {
    time = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      count += 1;
      segundos = 60 - count;

      setState(
        () {
          if (segundos == 0) {
            minutos -= 1;
            segundos = 0;
            count = 0;
          }
          if (minutos == 0 && segundos == 0) {
            count = 0;
            dispose();
          }
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$minutos:${segundos.toString().padLeft(2, '0')}',
      style: ApplicationTypography.poppinsRegular(
        14,
        ApplicationColors.baseBlue01,
      ),
    );
  }
}
