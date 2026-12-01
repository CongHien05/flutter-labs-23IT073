import 'dart:convert';

import 'package:http/http.dart' as http;

class NetworkHelper {
  const NetworkHelper({this.client});

  final http.Client? client;

  Future<Map<String, dynamic>> getData(Uri url) async {
    final response = await (client?.get(url) ?? http.get(url)).timeout(
      const Duration(seconds: 12),
    );
    if (response.statusCode != 200) {
      throw const FormatException('Weather service returned an error.');
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }
}
