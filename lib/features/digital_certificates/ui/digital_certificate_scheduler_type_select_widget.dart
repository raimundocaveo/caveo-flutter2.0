import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../personal/domain/models/digital_certificate_personal_model.dart';

class DigitalCertificateSchedulerTypeSelectWidget extends StatelessWidget {
  final DigitalCertificateScheduleType selectedType;
  final VoidCallback onPressed;

  const DigitalCertificateSchedulerTypeSelectWidget({
    super.key,
    required this.selectedType,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tokens.colors.lightBackground.s500,
      borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
      child: InkWell(
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
        splashColor: Tokens.colors.brand.s100,
        highlightColor: Colors.transparent,
        onTap: onPressed,
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(Tokens.spacing.s12),
                decoration: BoxDecoration(
                  color: Tokens.colors.neutralDark.s500,
                  borderRadius: BorderRadius.circular(Tokens.borderRadius.r999),
                ),
                child: Icon(
                  Icons.calendar_month,
                  size: 24,
                  color: Tokens.colors.lightBackground.s500,
                ),
              ),
              SizedBox(width: Tokens.spacing.s16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedType.translated,
                      style: Tokens.typography.paragraph01Bold.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selectedType.description,
                      style: Tokens.typography.paragraph01Regular.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: Tokens.spacing.s16),
              Text(
                'Alterar',
                style: Tokens.typography.paragraph01Bold.copyWith(
                  color: Tokens.colors.brandGreen.s600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
