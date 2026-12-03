class ArgumentException extends FormatException {
  ArgumentException(
    super.message, [
    this.command,
    this.argumentName,
    super.source,
    super.offset,
  ]);

  final String? command;
  final String? argumentName;

  @override
  String toString() => 'ArgumentException: $message';
}
