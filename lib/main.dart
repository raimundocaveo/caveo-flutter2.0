import 'dart:async';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'support/remote_config/remote_config_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    name: 'caveo',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Remote Config
  final remoteConfig = RemoteConfigProvider.instance;
  await remoteConfig.initialize();

  if (kReleaseMode) {
    await SentryFlutter.init(
      (options) {
        options.dsn = 'https://ed5be708a6bce354fddd99370355f81c@o4508336305340416.ingest.us.sentry.io/4508434287362048';
        options.tracesSampleRate = 1.0;
        options.profilesSampleRate = 1.0;
        options.sendDefaultPii = true;
      },
      appRunner: () => runApp(
        SentryWidget(child: const AppInitializer(child: AppModule())),
      ),
    );
  } else {
    runApp(const AppInitializer(child: AppModule()));
  }
}

class AppInitializer extends StatefulWidget {
  final Widget child;
  const AppInitializer({super.key, required this.child});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      initTrackingRequest();
    });
  }

  Future<void> initTrackingRequest() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;

    if (!mounted || status != TrackingStatus.notDetermined) return;

    await showCustomTrackingDialog();
    await Future.delayed(const Duration(milliseconds: 200));
    await AppTrackingTransparency.requestTrackingAuthorization();
  }

  Future<void> showCustomTrackingDialog() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajude a melhorar sua experiência'),
        content: const Text(
          'Podemos usar seus dados para oferecer conteúdos mais relevantes e personalizados. Sua privacidade é nossa prioridade, e você pode gerenciar isso a qualquer momento.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Não permitir'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Permitir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
