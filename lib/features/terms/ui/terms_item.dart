import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../support/components/show_terms_modal.dart';
import '../data/models/get_terms_response.dart';

class TermsItem extends StatelessWidget {
  const TermsItem({super.key, required this.term});

  final Term term;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tokens.colors.lightBackground.s500,
      borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
      child: InkWell(
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r12),
        onTap: () => showTermsModal(context, term.kind, term.rawText),
        child: IntrinsicHeight(
          child: Row(
            children: [
              _buildGradientBorder(),
              Expanded(
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(
                    horizontal: Tokens.spacing.s16,
                    vertical: Tokens.spacing.s20,
                  ),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Ler ',
                          style: Tokens.typography.paragraph02Medium.copyWith(
                            color: Tokens.colors.neutralDark.s500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: term.kind,
                          style: Tokens.typography.paragraph02Medium.copyWith(
                            color: Tokens.colors.neutralDark.s500,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradientBorder() {
    return Container(
      width: 3,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Tokens.borderRadius.r12),
          bottomLeft: Radius.circular(Tokens.borderRadius.r12),
        ),
        gradient: LinearGradient(
          colors: [
            Tokens.colors.brandGreen.s500,
            Tokens.colors.digitalBlue.s500,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }
}
