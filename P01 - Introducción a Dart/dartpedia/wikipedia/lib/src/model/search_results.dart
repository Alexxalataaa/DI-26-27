class SearchResult {
  SearchResult({required this.title, required this.url});

  final String title;
  final String url;
}

class SearchResults {
  SearchResults(this.results, {this.searchTerm});

  final List<SearchResult> results;
  final String? searchTerm;

  factory SearchResults.fromJson(List<Object?> json) {
    if (json
        case [
          final String term,
          final List<Object?> titles,
          List<Object?> _,
          final List<Object?> urls,
        ]
        when titles.length == urls.length) {
      final results = <SearchResult>[];
      for (var index = 0; index < titles.length; index++) {
        final title = titles[index];
        final url = urls[index];
        if (title is! String || url is! String) {
          throw FormatException('Invalid search result at index $index', json);
        }
        results.add(SearchResult(title: title, url: url));
      }
      return SearchResults(results, searchTerm: term);
    }
    throw FormatException('Could not deserialize SearchResults', json);
  }

  @override
  String toString() {
    final output = StringBuffer('\nSearchResults for $searchTerm:\n');
    for (final result in results) {
      output.writeln(result.url);
    }
    return output.toString();
  }
}
