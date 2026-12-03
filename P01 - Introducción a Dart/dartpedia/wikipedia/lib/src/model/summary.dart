import 'title_set.dart';

class Summary {
  Summary({
    required this.titles,
    required this.pageid,
    required this.extract,
    required this.extractHtml,
    required this.lang,
    required this.dir,
    this.url,
    this.description,
  });

  TitlesSet titles;
  int pageid;
  String extract;
  String extractHtml;
  String lang;
  String dir;
  String? url;
  String? description;

  factory Summary.fromJson(Map<String, Object?> json) {
    if (json case {
      'titles': final Map<String, Object?> titles,
      'pageid': final int pageid,
      'extract': final String extract,
      'extract_html': final String extractHtml,
      'lang': final String lang,
      'dir': final String dir,
    }) {
      final url = switch (json['content_urls']) {
        {'desktop': {'page': final String page}} => page,
        _ => null,
      };
      final description = json['description'];
      return Summary(
        titles: TitlesSet.fromJson(titles),
        pageid: pageid,
        extract: extract,
        extractHtml: extractHtml,
        lang: lang,
        dir: dir,
        url: url,
        description: description is String ? description : null,
      );
    }
    throw FormatException('Could not deserialize Summary', json);
  }

  @override
  String toString() =>
      'Summary[titles=$titles, pageid=$pageid, extract=$extract, '
      'extractHtml=$extractHtml, lang=$lang, dir=$dir, url=$url, '
      'description=$description]';
}
