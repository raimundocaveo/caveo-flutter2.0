import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import 'onboarding_button_widget.dart';

class OnboardingLogoutBottomsheetWidget extends StatelessWidget {
  const OnboardingLogoutBottomsheetWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.white,
        ),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.3,
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: const EdgeInsets.only(top: 32, right: 16, left: 16),
          child: Column(
            children: [
              Flex(
                direction: Axis.vertical,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Tokens.colors.neutral.s100,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Icon(
                      Icons.person_outline,
                      color: Tokens.colors.neutral.s500,
                      size: 56,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Teste de título',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Tokens.colors.neutral.s900,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'teste@mail.com',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Tokens.colors.neutral.s500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: OnboardingButtonWidget(
                        // isFill: false,
                        variant: ButtonVariant.secondary,
                        text: 'Sair da conta',
                        onPressed: () {}),
                  ),
                  const SizedBox(height: 14),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
