import 'package:command_runner/command_runner.dart';

const version = '0.0.1';

Future<void> main(List<String> arguments) async {
  final runner = CommandRunner(onOutput: write, onError: print)
    ..addCommand(HelpCommand());
  await runner.run(arguments);
}
