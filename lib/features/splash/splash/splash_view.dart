import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';

abstract class SplashViewModelProtocol {}

class SplashView extends StatelessWidget {
  final SplashViewModelProtocol viewModel;

  const SplashView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    precacheImage(const AssetImage(Constants.borealBackground), context);

    return Scaffold(
        backgroundColor: Tokens.colors.darkBackground.s500,
        body: Container(
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(Constants.borealBackground),
                    fit: BoxFit.cover)),
            child: Center(
              child: ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: [
                      Tokens.colors.digitalBlue.s500,
                      Tokens.colors.brandGreen.s500
                    ],
                  ).createShader(bounds);
                },
                blendMode: BlendMode.srcIn,
                child: SvgPicture.asset(
                  Constants.icCaveoLogoPath, // ignore: deprecated_member_use
                  // ignore: deprecated_member_use
                  color: Colors
                      .white, // necessário para permitir o shader funcionar corretamente
                ),
              ),
            )));
  }
}
