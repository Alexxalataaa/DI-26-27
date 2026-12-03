import 'arguments.dart';

class HelpCommand extends Command {
  HelpCommand() {
    help = 'Prints this usage information';
    addFlag(
      'verbose',
      abbr: 'v',
      help: 'When true, prints each command and its options.',
    );
    addOption(
      'command',
      abbr: 'c',
      help: 'Prints verbose usage for the specified command.',
    );
  }

  @override
  String get name => 'help';

  @override
  String get description => 'Prints usage information to the command line.';

  @override
  String run(ArgResults args) {
    return [
      runner.usage,
      for (final command in runner.commands) ' ${command.usage}',
    ].join('\n');
  }
}
