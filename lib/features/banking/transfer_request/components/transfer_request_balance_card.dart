import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

class TransferRequestBalanceCard extends StatelessWidget {
  final String title;
  final String balance;
  final String description;
  final VoidCallback onButtonPressed;

  const TransferRequestBalanceCard({
    Key? key,
    required this.title,
    required this.balance,
    required this.description,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: InkWell(
          onTap: onButtonPressed,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 0.3),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppFonts.golosTextRegular(
                            14,
                            AppColors.baseGreySubtitle02,
                          ),
                        ),
                        Text(
                          balance,
                          style: AppFonts.golosTextRegular(
                            17,
                            AppColors.baseGreySubtitle02,
                          ),
                        ),
                        Text(
                          description,
                          style: AppFonts.golosTextRegular(
                            10,
                            AppColors.baseGreySubtitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: onButtonPressed, // On tap for the button as well
                  borderRadius: BorderRadius.circular(100),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
