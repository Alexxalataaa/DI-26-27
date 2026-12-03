import 'dart:io';

import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  hierarchicalLoggingEnabled = true;
  final logger = Logger(name)..level = Level.ALL;
  final directory = Directory.fromUri(Platform.script.resolve('../logs/'))
    ..createSync(recursive: true);
  final now = DateTime.now();
  final file = File.fromUri(
    directory.uri.resolve('${now.year}_${now.month}_${now.day}_$name.txt'),
  );

  logger.onRecord.listen((record) {
    file.writeAsStringSync(
      '[${record.time} - ${record.loggerName}] '
      '${record.level.name}: ${record.message}\n',
      mode: FileMode.append,
    );
  });
  return logger;
}
