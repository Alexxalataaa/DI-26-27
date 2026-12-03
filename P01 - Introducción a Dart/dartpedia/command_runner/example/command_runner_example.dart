import 'package:command_runner/command_runner.dart';

class PrettyEcho extends Command {
  PrettyEcho() {
    help = 'Echoes text with ANSI colors.';
    valueHelp = 'STRING';
    addFlag('blue-only', abbr: 'b', help: 'Prints the whole text in blue.');
  }

  @override
  String get name => 'echo';

  @override
  bool get requiresArgument => true;

  @override
  String get description => 'Print input, but colorful.';

  @override
  String run(ArgResults args) {
    final text = args.commandArg;
    if (text == null) {
      throw ArgumentException(
        'This argument requires one positional argument',
        name,
      );
    }
    if (args.flag('blue-only')) return text.titleText;

    final words = text.split(' ');
    final coloredWords = <String>[];
    for (var index = 0; index < words.length; index++) {
      final word = words[index];
      coloredWords.add(switch (index % 3) {
        0 => word.titleText,
        1 => word.instructionText,
        _ => word.errorText,
      });
    }
    return coloredWords.join(' ');
  }
}

Future<void> main(List<String> arguments) async {
  final runner = CommandRunner()
    ..addCommand(HelpCommand())
    ..addCommand(PrettyEcho());
  await runner.run(arguments.isEmpty ? ['help'] : arguments);
}
