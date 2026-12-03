import '../model/summary.dart';
import 'request.dart';

Future<Summary> getRandomArticleSummary() async {
  final url = Uri.https('en.wikipedia.org', '/api/rest_v1/page/random/summary');
  final json = await requestJson<Map<String, Object?>>(
    url,
    'getRandomArticleSummary',
  );
  return Summary.fromJson(json);
}

Future<Summary> getArticleSummaryByTitle(String articleTitle) async {
  final url = Uri(
    scheme: 'https',
    host: 'en.wikipedia.org',
    pathSegments: ['api', 'rest_v1', 'page', 'summary', articleTitle.trim()],
  );
  final json = await requestJson<Map<String, Object?>>(
    url,
    'getArticleSummaryByTitle',
  );
  return Summary.fromJson(json);
}
