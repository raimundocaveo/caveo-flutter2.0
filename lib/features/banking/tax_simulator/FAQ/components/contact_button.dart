import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import 'contact_button_viewmodel.dart';

class ContactButton extends StatelessWidget {
  const ContactButton({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ContactButtonViewModel>();

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Tokens.colors.lightBackground.s600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          backgroundColor: Colors.transparent,
          minimumSize: Size.fromHeight(Tokens.spacing.s52),
          padding: EdgeInsets.zero,
        ),
        onPressed: () {
          vm.helpCommand.execute();
        },
        child: Text(
          'Falar com atendimento',
          style: Tokens.typography.heading02Medium.copyWith(
            color: Tokens.colors.neutralDark.s500,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
