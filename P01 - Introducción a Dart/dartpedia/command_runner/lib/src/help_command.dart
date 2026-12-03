import 'arguments.dart';
import 'console.dart';
import 'exceptions.dart';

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
    final buffer = StringBuffer()..writeln(runner.usage.titleText);

    if (args.flag('verbose')) {
      for (final command in runner.commands) {
        buffer.write(_renderCommandVerbose(command));
      }
      return buffer.toString().trimRight();
    }

    if (args.hasOption('command')) {
      final input = args.getOption('command').input;
      final command = runner.commands.firstWhere(
        (command) => command.name == input,
        orElse: () => throw ArgumentException(
          'Input $input is not a known command.',
          name,
        ),
      );
      return _renderCommandVerbose(command).trimRight();
    }

    for (final command in runner.commands) {
      buffer.writeln(command.usage);
    }
    return buffer.toString().trimRight();
  }

  String _renderCommandVerbose(Command command) {
    const indent = '          ';
    final buffer = StringBuffer()..writeln(command.usage.instructionText);
    final helpText = command.help;
    if (helpText != null) buffer.writeln('$indent $helpText');

    if (command.valueHelp != null) {
      buffer.writeln(
        '$indent [Argument] Required? ${command.requiresArgument}, '
        'Type: ${command.valueHelp}, Default: ${command.defaultValue ?? 'none'}',
      );
    }

    buffer.writeln('$indent Options:');
    for (final option in command.options) {
      buffer.writeln('$indent ${option.usage}');
    }
    return buffer.toString();
  }
}
