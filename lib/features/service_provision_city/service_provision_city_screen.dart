import 'package:flutter/widgets.dart';

import '../../design-system/tokens.dart';
import '../../support/components/scrollable_scaffold.dart';

class ServiceProvisionCityScreen extends StatefulWidget {
  const ServiceProvisionCityScreen({super.key});

  @override
  State<ServiceProvisionCityScreen> createState() =>
      _ServiceProvisionCityScreenState();
}

class _ServiceProvisionCityScreenState
    extends State<ServiceProvisionCityScreen> {
  @override
  Widget build(BuildContext context) {
    return ScrollableScaffold(
      title: 'Cidade prestadora de serviços',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informe o local que prestou serviço',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Caso o local de prestação de serviço seja diferente do local padrão do hospital/paciente, altere para o local correto',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
          ),
        ],
      ),
    );
  }
}
