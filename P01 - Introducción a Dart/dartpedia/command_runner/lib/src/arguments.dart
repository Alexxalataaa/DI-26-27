import 'dart:async';
import 'dart:collection';

import 'command_runner_base.dart';

abstract class CliElement {
  String get name;
  String? get help;
  Object? get defaultValue;
  String? get valueHelp;
  String get usage;
}

enum OptionType { flag, option }

class Option extends CliElement {
  Option(
    this.name, {
    required this.type,
    this.help,
    this.abbr,
    this.defaultValue,
    this.valueHelp,
  });

  @override
  final String name;
  final OptionType type;
  @override
  final String? help;
  final String? abbr;
  @override
  final Object? defaultValue;
  @override
  final String? valueHelp;

  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr,--$name: $help';
    }

    return '--$name: $help';
  }
}

abstract class Command extends CliElement {
  String get description;
  bool get requiresArgument => false;

  late CommandRunner runner;

  @override
  String? help;
  @override
  String? defaultValue;
  @override
  String? valueHelp;

  final Set<Option> _options = {};

  UnmodifiableSetView<Option> get options => UnmodifiableSetView(_options);

  void addFlag(String name, {String? help, String? abbr, String? valueHelp}) {
    _options.add(
      Option(
        name,
        type: OptionType.flag,
        help: help,
        abbr: abbr,
        defaultValue: false,
        valueHelp: valueHelp,
      ),
    );
  }

  void addOption(
    String name, {
    String? help,
    String? abbr,
    String? defaultValue,
    String? valueHelp,
  }) {
    _options.add(
      Option(
        name,
        type: OptionType.option,
        help: help,
        abbr: abbr,
        defaultValue: defaultValue,
        valueHelp: valueHelp,
      ),
    );
  }

  FutureOr<Object?> run(ArgResults args);

  @override
  String get usage => '$name:  $description';
}

class ArgResults {
  Command? command;
  String? commandArg;
  Map<Option, Object?> options = {};

  bool flag(String name) {
    for (final option in options.keys.where(
      (option) => option.type == OptionType.flag,
    )) {
      if (option.name == name) {
        return options[option] as bool;
      }
    }
    return false;
  }

  bool hasOption(String name) {
    return options.keys.any((option) => option.name == name);
  }

  ({Option option, Object? input}) getOption(String name) {
    final entry = options.entries.firstWhere(
      (entry) => entry.key.name == name || entry.key.abbr == name,
    );

    return (option: entry.key, input: entry.value);
  }
}
