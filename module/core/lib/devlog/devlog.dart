import 'dart:developer' as dev;
import 'package:flutter/foundation.dart';

enum LogLevel { info, warning, error, debug, success }

class DevLog {
  DevLog._();

  static void _log(
    LogLevel level,
    String message,
    String tag, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;

    const String reset = '\x1B[0m';
    const String red = '\x1B[31m';
    const String green = '\x1B[32m';
    const String yellow = '\x1B[33m';
    const String blue = '\x1B[34m';
    const String magenta = '\x1B[35m';

    String color;
    String levelName;

    switch (level) {
      case LogLevel.info:
        color = blue;
        levelName = 'INFO';
        break;
      case LogLevel.warning:
        color = yellow;
        levelName = 'WARNING';
        break;
      case LogLevel.error:
        color = red;
        levelName = 'ERROR';
        break;
      case LogLevel.debug:
        color = magenta;
        levelName = 'DEBUG';
        break;
      case LogLevel.success:
        color = green;
        levelName = 'SUCCESS';
        break;
    }

    final time = DateTime.now().toIso8601String().split('T').last;
    final logMessage = '$color[$levelName] [$tag] $time: $message$reset';

    dev.log(
      logMessage,
      name: 'AppLog',
      error: error,
      stackTrace: stackTrace,
      level: _getDeveloperLogLevel(level),
    );
  }

  static int _getDeveloperLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.info:
      case LogLevel.success:
        return 800; // INFO
      case LogLevel.warning:
        return 900; // WARNING
      case LogLevel.error:
        return 1000; // SEVERE
      case LogLevel.debug:
        return 700; // FINE
    }
  }

  static void info(String message, String tag) => _log(LogLevel.info, message, tag);

  static void warning(String message, String tag) => _log(LogLevel.warning, message, tag);

  static void error(String message, String tag, {Object? error, StackTrace? stackTrace}) => _log(
        LogLevel.error,
        message,
        tag,
        error: error,
        stackTrace: stackTrace,
      );

  static void debug(String message, String tag) => _log(LogLevel.debug, message, tag);

  static void success(String message, String tag) => _log(LogLevel.success, message, tag);
}
