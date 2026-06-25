import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/core/storage/hive/hive_storage_service.dart';
import 'package:gctl_apps/core/storage/secure/secure_storage_service.dart';

Future<void> registerStorageModule() async {
  sl.registerLazySingleton<SecureStorageService>(() => SecureStorageService());

  final hiveService = HiveStorageService();
  await hiveService.init();
  sl.registerLazySingleton<HiveStorageService>(() => hiveService);
}
