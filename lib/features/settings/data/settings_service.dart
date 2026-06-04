import 'package:shared_preferences/shared_preferences.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';

class SettingsService {
  static const _kHeight = 'pref_height';
  static const _kSponsor = 'pref_sponsorblock';
  static const _kBgAudio = 'pref_bg_audio';

  static Future<AppSettings> load() async {
    final p = await SharedPreferences.getInstance();
    return AppSettings(
      preferredHeight: p.getInt(_kHeight) ?? 720,
      sponsorBlock: p.getBool(_kSponsor) ?? true,
      backgroundAudio: p.getBool(_kBgAudio) ?? true,
    );
  }

  static Future<void> save(AppSettings s) async {
    final p = await SharedPreferences.getInstance();
    await Future.wait([
      p.setInt(_kHeight, s.preferredHeight),
      p.setBool(_kSponsor, s.sponsorBlock),
      p.setBool(_kBgAudio, s.backgroundAudio),
    ]);
  }
}
