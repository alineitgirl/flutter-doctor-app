import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock_provider.g.dart';

/// Источник текущего времени. В тестах подменяется фиксированной датой.
@Riverpod(keepAlive: true)
DateTime Function() clock(Ref ref) => DateTime.now;
