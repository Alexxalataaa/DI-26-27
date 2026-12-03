import 'dart:io';

import 'package:command_runner/command_runner.dart';
import 'package:logging/logging.dart';
import 'package:wikipedia/wikipedia.dart';

class GetArticleCommand extends Command {
  GetArticleCommand({required this.logger}) {
    help = 'Gets an article by its Wikipedia title.';
    defaultValue = 'cat';
    valueHelp = 'STRING';
  }

  final Logger logger;

  @override
  String get name => 'article';

  @override
  String get description => 'Read an article from Wikipedia.';

  @override
  Future<String> run(ArgResults args) async {
    final title = args.commandArg ?? defaultValue!;
    try {
      final articles = await getArticleByTitle(title);
      if (articles.isEmpty) return 'No article found for "$title".';

      final article = articles.first;
      final extract = article.extract.split(RegExp(r'\s+')).take(500).join(' ');
      return '\n=== ${article.title.titleText} ===\n\n$extract';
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
