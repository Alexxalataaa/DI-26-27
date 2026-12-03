import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'arguments.dart';
import 'exceptions.dart';

class CommandRunner {
  CommandRunner({this.onOutput, this.onError});

  final Map<String, Command> _commands = {};
  FutureOr<void> Function(String)? onOutput;
  FutureOr<void> Function(Object)? onError;

  UnmodifiableSetView<Command> get commands =>
      UnmodifiableSetView(_commands.values.toSet());

  Future<void> run(List<String> input) async {
    try {
      final results = parse(input);
      final command = results.command;
      if (command != null) {
        final output = await command.run(results);
        final handleOutput = onOutput;
        if (handleOutput == null) {
          print(output);
        } else {
          await handleOutput(output.toString());
        }
      }
    } on Exception catch (exception) {
      final handleError = onError;
      if (handleError == null) {
        rethrow;
      }
      await handleError(exception);
    }
  }

  void addCommand(Command command) {
    _commands[command.name] = command;
    command.runner = this;
  }

  ArgResults parse(List<String> input) {
    final results = ArgResults();
    if (input.isEmpty) return results;

    final command = _commands[input.first];
    if (command == null) {
      throw ArgumentException(
        'The first word of input must be a command.',
        null,
        input.first,
      );
    }
    results.command = command;

    if (input.length > 1 && _commands.containsKey(input[1])) {
      throw ArgumentException(
        'Input can only contain one command. Got ${input[1]} and ${command.name}',
        null,
        input[1],
      );
    }

    for (var index = 1; index < input.length; index++) {
      final token = input[index];
      if (!token.startsWith('-')) {
        if (results.commandArg != null) {
          throw ArgumentException(
            'Commands can only have up to one argument.',
            command.name,
            token,
          );
        }
        results.commandArg = token;
        continue;
      }

      final name = token.substring(token.startsWith('--') ? 2 : 1);
      final option = command.options.firstWhere(
        (option) => option.name == name || option.abbr == name,
        orElse: () => throw ArgumentException(
          'Unknown option $token',
          command.name,
          token,
        ),
      );
      if (option.type == OptionType.flag) {
        results.options[option] = true;
        continue;
      }

      if (index + 1 >= input.length) {
        throw ArgumentException(
          'Option ${option.name} requires an argument',
          command.name,
          option.name,
        );
      }
      final value = input[index + 1];
      if (value.startsWith('-')) {
        throw ArgumentException(
          'Option ${option.name} requires an argument, but got another option $value',
          command.name,
          option.name,
        );
      }
      results.options[option] = value;
      index++;
    }
    return results;
  }

  String get usage {
    final executable = Platform.script.pathSegments.last;
    return 'Usage: dart bin/$executable <command> [commandArg?] [...options?]';
  }
}
