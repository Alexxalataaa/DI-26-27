import '../model/article.dart';
import 'request.dart';

Future<List<Article>> getArticleByTitle(String title) async {
  final url = Uri.https('en.wikipedia.org', '/w/api.php', {
    'action': 'query',
    'format': 'json',
    'titles': title.trim(),
    'prop': 'extracts',
    'explaintext': '',
  });
  final json = await requestJson<Map<String, Object?>>(
    url,
    'getArticleByTitle',
  );
  return Article.listFromJson(json);
}
