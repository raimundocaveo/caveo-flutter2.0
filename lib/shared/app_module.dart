import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'caveo_app.dart';
import 'providers/analytics_filter_provider.dart';
import 'providers/home_app_provider.dart';
import 'repositories/apiclient.dart';
import 'services/analytics_service.dart';
import 'services/auth_service.dart';
import 'services/bank_data_service.dart';
import 'services/bank_service.dart';
import 'services/cliente_service.dart';
import 'services/empresa_service.dart';
import 'services/fatura_service.dart';
import 'services/ferramenta_service.dart';
import 'services/forma_recebimento_service.dart';
import 'services/meio_pagamento_service.dart';
import 'services/notification/cloud_messaging_service.dart';
import 'services/notification/notification_service.dart';
import 'services/servico_por_status_service.dart';
import 'services/servico_service.dart';
import 'services/storage_service.dart';
import 'services/subtipo_service.dart';
import 'services/tipo_service.dart';
import 'services/tributo_service.dart';

class AppModule extends StatelessWidget {
  const AppModule({Key key}) : super(key: key);
  @override
  Widget build(context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(create: (_) => ApiClient()),
        Provider<StorageService>(create: (_) => StorageService()),
        Provider<NotificationService>(create: (context) => NotificationService()),
        Provider<CloudMessagingService>(
          create: (context) => CloudMessagingService(
            context.read<NotificationService>(),
          ),
        ),
        ChangeNotifierProvider(create: (_) => AnalyticsFilterProvider()),
        ChangeNotifierProvider(create: (_) => HomeAppProvider()),
        Provider<AuthService>(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return AuthService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return TipoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return BankService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return BankDataService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return FormaRecebimentoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return MeioPagamentoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return ClienteService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return EmpresaService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return SubtipoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return ServicoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return ServicoPorStatusService(client: client);
        }),
        Provider<FerramentaService>(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return FerramentaService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return TributoService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return FaturaService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return AnalyticsService(client: client);
        }),
      ],
      child: CaveoApp(),
    );
  }
}
