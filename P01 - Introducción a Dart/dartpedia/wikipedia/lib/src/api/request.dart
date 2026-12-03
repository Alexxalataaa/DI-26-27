import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

Future<T> requestJson<T>(Uri url, String operation) async {
  final response = await http.get(
    url,
    headers: {
      'User-Agent':
          'Dartpedia/0.0.1 (https://github.com/Alexxalataaa/DI-26-27)',
    },
  );
  if (response.statusCode != 200) {
    throw HttpException(
      '$operation returned HTTP ${response.statusCode}',
      uri: url,
    );
  }

  final decoded = jsonDecode(utf8.decode(response.bodyBytes));
  if (decoded is! T) {
    throw FormatException('Unexpected JSON response for $operation');
  }
  return decoded;
}
