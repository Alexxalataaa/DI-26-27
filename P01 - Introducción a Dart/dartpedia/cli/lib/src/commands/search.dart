import 'dart:io';

import 'package:command_runner/command_runner.dart';
import 'package:logging/logging.dart';
import 'package:wikipedia/wikipedia.dart';

class SearchCommand extends Command {
  SearchCommand({required this.logger}) {
    help = 'Prints links to articles that match the search term.';
    valueHelp = 'STRING';
    addFlag(
      'im-feeling-lucky',
      help: 'Also shows a summary of the first matching article.',
    );
  }

  final Logger logger;

  @override
  String get name => 'search';

  @override
  String get description => 'Search for Wikipedia articles.';

  @override
  bool get requiresArgument => true;

  @override
  Future<String> run(ArgResults args) async {
    final term = args.commandArg?.trim();
    if (term == null || term.isEmpty) {
      throw ArgumentException('Please include a search term', name);
    }

    try {
      final results = await search(term);
      if (results.results.isEmpty) return 'No articles found for "$term".';

      final buffer = StringBuffer('Search results:\n');
      if (args.flag('im-feeling-lucky')) {
        final article = await getArticleSummaryByTitle(
          results.results.first.title,
        );
        buffer
          ..writeln('Lucky you!')
          ..writeln(article.titles.normalized.titleText);
        final description = article.description;
        if (description != null) buffer.writeln(description);
        buffer
          ..writeln(article.extract)
          ..writeln()
          ..writeln('All results:');
      }

      for (final result in results.results) {
        buffer.writeln('${result.title} - ${result.url}');
      }
      return buffer.toString().trimRight();
    } on HttpException catch (error) {
      logger
        ..warning(error)
        ..info(usage);
      return error.message;
    } on FormatException catch (error) {
      logger
        ..warning(error)
        ..info(usage);
      return error.message;
    }
  }
}
