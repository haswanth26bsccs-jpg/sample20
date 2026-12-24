import 'package:url_launcher/url_launcher.dart';

class LauncherService {
  static Future<bool> dialNumber(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone.trim());
    return launchUrl(uri);
  }

  static Future<bool> sendSms(String phone, String body) async {
    final uri = Uri(
      scheme: 'sms',
      path: phone.trim(),
      queryParameters: {'body': body},
    );
    return launchUrl(uri);
  }

  static Future<bool> openMapsQuery(String query) async {
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': query,
    });
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<bool> openWebUrl(String url) async {
    final uri = Uri.parse(url);
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
