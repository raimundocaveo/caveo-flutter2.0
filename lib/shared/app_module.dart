import 'package:caveo/shared/providers/analytics_filter_provider.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/services/analytics_service.dart';
import 'package:caveo/shared/services/empresa_service.dart';
import 'package:caveo/shared/services/fatura_service.dart';
import 'package:caveo/shared/services/forma_recebimento_service.dart';
import 'package:caveo/shared/services/meio_pagamento_service.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:caveo/shared/services/storage_service.dart';
import 'package:caveo/shared/services/subtipo_service.dart';
import 'package:caveo/shared/services/ferramenta_service.dart';
import 'package:caveo/shared/services/tipo_service.dart';
import 'package:caveo/shared/services/tributo_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_widget.dart';

class AppModule extends StatelessWidget {
  Widget build(context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(create: (_) => ApiClient()),
        Provider<StorageService>(create: (_) => StorageService()),
        ChangeNotifierProvider.value(value: AnalyticsFilterProvider()),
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
