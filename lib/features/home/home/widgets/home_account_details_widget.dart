import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class HomeAccountDetailsWidget extends StatelessWidget {
  const HomeAccountDetailsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: Axis.horizontal,
      children: [
        Text(
          'Saldo em conta',
          style: Tokens.typography.heading02Regular.copyWith(
            color: Colors.white,
          ),
        ),
        const Spacer(),
        Row(
          children: [
            InkWell(
              onTap: () {}, // adicione o callback necessário
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Ver extrato',
                    style: Tokens.typography.paragraph02Regular.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward, // substitua pelo ícone desejado
                    color: Colors.white,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
