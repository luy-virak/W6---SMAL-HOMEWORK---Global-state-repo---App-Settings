import '../../../model/settings/app_settings.dart';
import 'app_settings_repository.dart';

/// In-memory mock implementation.
///
/// Keeps the starter code dependency-free while meeting the homework
/// requirement to persist settings through a repository.
class AppSettingsRepositoryMock implements AppSettingsRepository {
  AppSettings _cache = AppSettings(themeColor: ThemeColor.blue);

  @override
  Future<AppSettings> load() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return _cache;
  }

  @override
  Future<void> save(AppSettings settings) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _cache = settings;
  }
}
