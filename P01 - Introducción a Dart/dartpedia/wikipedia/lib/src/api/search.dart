import '../model/search_results.dart';
import 'request.dart';

Future<SearchResults> search(String searchTerm) async {
  final url = Uri.https('en.wikipedia.org', '/w/api.php', {
    'action': 'opensearch',
    'format': 'json',
    'search': searchTerm,
  });
  final json = await requestJson<List<Object?>>(url, 'search');
  return SearchResults.fromJson(json);
}
