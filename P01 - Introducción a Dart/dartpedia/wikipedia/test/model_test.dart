import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:wikipedia/src/model/article.dart';
import 'package:wikipedia/src/model/search_results.dart';
import 'package:wikipedia/src/model/summary.dart';

const dartLangSummaryJson = 'test/test_data/dart_lang_summary.json';
const catExtractJson = 'test/test_data/cat_extract.json';
const openSearchResponse = 'test/test_data/open_search_response.json';

void main() {
  group('Wikipedia JSON deserialization', () {
    test('reads the Dart page summary', () async {
      final input = await File(dartLangSummaryJson).readAsString();
      final summary = Summary.fromJson(
        jsonDecode(input) as Map<String, Object?>,
      );

      expect(summary.titles.canonical, 'Dart_(programming_language)');
      expect(summary.lang, 'en');
      expect(summary.url, endsWith('/wiki/Dart_(programming_language)'));
    });

    test('reads the title and extract of the Cat article', () async {
      final input = await File(catExtractJson).readAsString();
      final articles = Article.listFromJson(
        jsonDecode(input) as Map<String, Object?>,
      );

      expect(articles.first.title.toLowerCase(), 'cat');
      expect(articles.first.extract, isNotEmpty);
    });

    test('pairs OpenSearch titles and URLs', () async {
      final input = await File(openSearchResponse).readAsString();
      final results = SearchResults.fromJson(
        jsonDecode(input) as List<Object?>,
      );

      expect(results.searchTerm, 'dart');
      expect(results.results, hasLength(10));
      expect(results.results.first.title, 'Dart');
      expect(results.results.first.url, 'https://en.wikipedia.org/wiki/Dart');
    });
  });
}
