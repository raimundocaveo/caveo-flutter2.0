import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class AllSetBanner extends StatelessWidget {
  final VoidCallback onContinue;

  const AllSetBanner({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tokens.colors.success.s100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Tokens.colors.success.s700),
          const SizedBox(width: 12),
          Expanded(child: Text('All set! You can continue.', style: Theme.of(context).textTheme.bodyMedium)),
          ElevatedButton(onPressed: onContinue, child: const Text('Continue')),
        ],
      ),
    );
  }
}
