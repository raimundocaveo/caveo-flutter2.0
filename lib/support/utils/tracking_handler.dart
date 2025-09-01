import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';

class TrackingHandler {
  TrackingHandler._();

  static Future<void> initTrackingRequest(BuildContext context) async {
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;

      if (status != TrackingStatus.notDetermined || !context.mounted) return;

      final shouldRequest = await _showCustomTrackingDialog(context);

      if (shouldRequest && context.mounted) {
        await Future.delayed(const Duration(milliseconds: 200));
        await AppTrackingTransparency.requestTrackingAuthorization();
      }
    } on Exception catch (e, s) {
      debugPrint('error: $e');
      debugPrint('stack trace: $s');
    }
  }

  static Future<bool> _showCustomTrackingDialog(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajude a melhorar sua experiência'),
        content: const Text(
          'Podemos usar seus dados para oferecer conteúdos mais relevantes e personalizados. '
          'Sua privacidade é nossa prioridade, e você pode gerenciar isso a qualquer momento.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continuar sem permitir'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  static Future<bool> isTrackingPermissionGranted() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;
    return status == TrackingStatus.authorized;
  }
}
