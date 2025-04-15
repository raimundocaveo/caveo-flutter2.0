import 'package:flutter/material.dart';

class OnboardingHelpButton extends StatelessWidget {
  const OnboardingHelpButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: ButtonStyle(
        padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
          const EdgeInsets.all(0),
        ),
        side: MaterialStateProperty.all(BorderSide.none),
        backgroundColor:
            const MaterialStatePropertyAll<Color>(Colors.transparent),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
      ),
      onPressed: () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'Ajuda',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
          SizedBox(width: 8),
          Icon(
            Icons.help_rounded,
            color: Color(0xFF6B7280),
          ),
        ],
      ),
    );
  }
}
