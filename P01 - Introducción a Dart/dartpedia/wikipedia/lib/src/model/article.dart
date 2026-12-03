class Article {
  Article({required this.title, required this.extract});

  final String title;
  final String extract;

  static List<Article> listFromJson(Map<String, Object?> json) {
    if (json case {'query': {'pages': final Map<String, Object?> pages}}) {
      return [
        for (final page in pages.values)
          if (page case {
            'title': final String title,
            'extract': final String extract,
          })
            Article(title: title, extract: extract),
      ];
    }
    throw FormatException('Could not deserialize Article', json);
  }

  Map<String, Object?> toJson() => {'title': title, 'extract': extract};

  @override
  String toString() => 'Article{title: $title, extract: $extract}';
}
