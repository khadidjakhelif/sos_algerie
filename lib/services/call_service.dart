import 'package:url_launcher/url_launcher.dart';

class CallService {
  static Future<void> callEmergency() async {
    final uri = Uri.parse("tel:14");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw "Impossible d'appeler les secours";
    }
  }
}
