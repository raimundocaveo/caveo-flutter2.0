import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../design-system/tokens.dart';
import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/rounded_text_input.dart';

abstract class SignInViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get hasKeyboard;
  bool get isObscurePassword;
  String? get emailErrorText;
  String? get passwordErrorText;

  void didTapSignIn();
  void didTapShowPassword();
  void didTapPasswordRecovery();
  void updateEmail(String email);
  void updatePassword(String password);
}

class SignInView extends StatelessWidget {
  final SignInViewModelProtocol viewModel;

  const SignInView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: LayoutBuilder(
        builder: (_, constraints) {
          return DefaultScrollView(
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipPath(
                        clipper: RoundedBottomPath(),
                        child: AnimatedContainer(
                          height: viewModel.hasKeyboard
                              ? constraints.maxHeight * 0.35
                              : constraints.maxHeight * 0.5,
                          duration: const Duration(milliseconds: 200),
                          child: _selectAnimatedContainerChild(),
                        ),
                      ),
                      Positioned(
                        top: 92,
                        left: 40,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: _selectCaveoIconWidget(),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: viewModel.hasKeyboard ? 2 : 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: AnimatedBuilder(
                      animation: viewModel,
                      builder: (_, __) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Spacer(),
                            Text(
                              l10n.signInEmailTitle,
                              style: AppFonts.golosTextMedium(
                                  14, AppColors.greyMiddle),
                            ),
                            const SizedBox(height: 8),
                            RoundedTextInput(
                              onChange: viewModel.updateEmail,
                              errorText: viewModel.emailErrorText,
                              hintText: l10n.signInEmailInputHint,
                              suffixIcon: const Icon(
                                FontAwesomeIcons.at,
                                size: 16,
                                color: ApplicationColors.lightGrey80,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Spacer(),
                            Text(
                              l10n.signInPasswordLabel,
                              style: AppFonts.golosTextMedium(
                                  14, AppColors.greyMiddle),
                            ),
                            const SizedBox(height: 8),
                            RoundedTextInput(
                              errorText: viewModel.passwordErrorText,
                              hintText: l10n.signInPasswordInputHint,
                              onChange: viewModel.updatePassword,
                              obscureText: viewModel.isObscurePassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  FontAwesomeIcons.lock,
                                  size: 16,
                                  color: viewModel.isObscurePassword
                                      ? ApplicationColors.lightGrey80
                                      : ApplicationColors.lightRed,
                                ),
                                onPressed: viewModel.didTapShowPassword,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Spacer(),
                            InkWell(
                              onTap: viewModel.didTapSignIn,
                              child: Container(
                                constraints:
                                    const BoxConstraints(minHeight: 52),
                                width: double.maxFinite,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: ApplicationColors.greenMainButton01,
                                  borderRadius: BorderRadius.circular(32),
                                ),
                                child: _textChild(),
                              ),
                            ),
                            const SizedBox(height: 4),
                            TextButton(
                              onPressed: viewModel.didTapPasswordRecovery,
                              child: Text(
                                l10n.signInForgotYourPasswordInputTitle,
                                style: AppFonts.golosTextSemiBold(
                                  12,
                                  AppColors.lightGrey01,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Spacer(),
                          ],
                        );
                      },
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _textChild() {
    if (viewModel.isLoading) {
      return const FittedBox(
        child: SpinKitThreeBounce(size: 30, color: ApplicationColors.white),
      );
    }

    return Text(
      Localize.instance.l10n.signInEnterLabel,
      style: AppFonts.golosTextSemiBold(
        16,
        AppColors.white,
      ),
    );
  }

  Widget _selectCaveoIconWidget() {
    if (viewModel.hasKeyboard) return const SizedBox.shrink();

    return ShaderMask(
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
    );
  }

  Widget _selectAnimatedContainerChild() {
    if (!viewModel.hasKeyboard) {
      return SizedBox(
        width: double.maxFinite,
        child: SvgPicture.asset(
          Constants.imgDoctorAndPhonePath,
          fit: BoxFit.fitWidth,
        ),
      );
    }

    return Container(
      width: double.maxFinite,
      color: ApplicationColors.lightGrey03,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 28),
          SizedBox(
            child: SvgPicture.asset(
              Constants.icOriginalCaveoPath,
            ),
          ),
        ],
      ),
    );
  }
}
