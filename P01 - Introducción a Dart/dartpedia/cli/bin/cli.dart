import 'package:cli/cli.dart';
import 'package:command_runner/command_runner.dart';

const version = '0.0.1';

Future<void> main(List<String> arguments) async {
  final logger = initFileLogger('errors');
  final runner =
      CommandRunner(
          onOutput: write,
          onError: (error) {
            logger.warning(error);
            print(error);
          },
        )
        ..addCommand(HelpCommand())
        ..addCommand(SearchCommand(logger: logger))
        ..addCommand(GetArticleCommand(logger: logger));

  try {
    await runner.run(arguments);
  } on Error catch (error, stackTrace) {
    logger.severe('$error\n$stackTrace');
    rethrow;
  }
}
