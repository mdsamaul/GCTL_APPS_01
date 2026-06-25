import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

abstract final class ServiceLocator {
  static GetIt get I => sl;

  static Future<void> reset() => sl.reset();
}
