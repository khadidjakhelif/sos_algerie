import 'package:url_launcher/url_launcher.dart';

class SMSService {
  static Future<void> sendSOS(String number, String message) async {
    final uri = Uri.parse("sms:$number?body=${Uri.encodeComponent(message)}");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw "Impossible d'envoyer le SMS";
    }
  }
}
