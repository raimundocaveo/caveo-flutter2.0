import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';

class TrackingHandler {
  TrackingHandler._();

  static Future<void> initTrackingRequest(BuildContext context) async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;

    if (status != TrackingStatus.notDetermined || !context.mounted) return;

    await _showCustomTrackingDialog(context);
    await Future.delayed(const Duration(milliseconds: 200));
    await AppTrackingTransparency.requestTrackingAuthorization();
  }

  static Future<void> _showCustomTrackingDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajude a melhorar sua experiência'),
        content: const Text(
          'Podemos usar seus dados para oferecer conteúdos mais relevantes e personalizados. '
          'Sua privacidade é nossa prioridade, e você pode gerenciar isso a qualquer momento.',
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
}
