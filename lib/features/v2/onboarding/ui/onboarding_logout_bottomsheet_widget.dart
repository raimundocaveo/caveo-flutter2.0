import 'package:flutter/material.dart';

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
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: Color(0xFF6B7280),
                      size: 56,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Teste de título',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'teste@mail.com',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF6B7280),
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
