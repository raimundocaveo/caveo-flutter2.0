import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpButtonViewModel {
  late final helpCommand = Command0(_handleWhatsappHelp);

  final contactUrl = 'https://wa.me/5511974952021';

  AsyncResult<Unit> _handleWhatsappHelp() async {
    try {
      final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(contactUrl));

      if (!canLaunchWhatsapp) {
        return Failure(Exception('Cannot launch WhatsApp'));
      }

      await launchUrl(
        Uri.parse(contactUrl),
        mode: LaunchMode.externalApplication,
      );

      return const Success(unit);
    } on Object catch (_) {
      return Failure(Exception('Erro ao abrir o canal de atendimento'));
    }
  }
}
