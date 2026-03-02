import '../../../model/settings/app_settings.dart';

/// Abstract repository used to load and persist [AppSettings].
abstract class AppSettingsRepository {
  Future<AppSettings> load();

  Future<void> save(AppSettings settings);
}
