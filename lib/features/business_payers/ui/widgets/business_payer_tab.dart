import 'package:flutter/material.dart';

import 'business_payer_item.dart';

class BusinessPayerTab extends StatefulWidget {
  const BusinessPayerTab({super.key});

  @override
  State<BusinessPayerTab> createState() => _BusinessPayerTabState();
}

class _BusinessPayerTabState extends State<BusinessPayerTab> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            BusinessPayerItem(
              documentNumber: '123456',
              enterpriseName: 'Cliente 1',
            ),
            BusinessPayerItem(
              documentNumber: '654321',
              enterpriseName: 'Cliente 2',
            ),
          ]),
        ),
      ],
    );
  }
}
