import 'package:command_runner/command_runner.dart';

Future<void> main(List<String> arguments) async {
  final runner = CommandRunner()..addCommand(HelpCommand());
  await runner.run(arguments.isEmpty ? ['help'] : arguments);
}
