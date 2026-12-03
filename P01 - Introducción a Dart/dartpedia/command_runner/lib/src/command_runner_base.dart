import 'dart:collection';
import 'dart:io';

import 'arguments.dart';

class CommandRunner {
  final Map<String, Command> _commands = {};

  UnmodifiableSetView<Command> get commands =>
      UnmodifiableSetView(_commands.values.toSet());

  Future<void> run(List<String> input) async {
    final results = parse(input);
    final command = results.command;
    if (command != null) {
      final output = await command.run(results);
      print(output);
    }
  }

  void addCommand(Command command) {
    _commands[command.name] = command;
    command.runner = this;
  }

  ArgResults parse(List<String> input) {
    return ArgResults()..command = _commands[input.first];
  }

  String get usage {
    final executable = Platform.script.pathSegments.last;
    return 'Usage: dart bin/$executable <command> [commandArg?] [...options?]';
  }
}
