import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../utils/constants.dart';

const _uuid = Uuid();

class SettingsService {
  SettingsService();

  static const String _deepLApiKeyKey = 'deepl_api_key';
  static const String _deepLApiTypeKey = 'deepl_api_type'; // 'free' or 'pro'
  static const String _targetLangKey = 'target_lang';
  static const String _deepLTargetLangKey = 'deepl_target_lang'; // legacy
  static const String defaultTargetLang = 'EN';

  // Window size persistence
  static const String _windowWidthKey = 'window_width';
  static const String _windowHeightKey = 'window_height';
  static const String _windowMaximizedKey = 'window_maximized';
  static const double defaultWindowWidth = 1280;
  static const double defaultWindowHeight = 720;

  // Review / FSRS settings
  static const String _desiredRetentionKey = 'desired_retention';
  static const double defaultDesiredRetention = 0.9;
  static const double minDesiredRetention = 0.80;
  static const double maxDesiredRetention = 0.97;
  static const String _newCardsPerDayKey = 'new_cards_per_day';
  static const int defaultNewCardsPerDay = 20;
  static const int maxNewCardsPerDay = 50;
  static const String _sessionCardLimitKey = 'session_card_limit';
  static const int defaultSessionCardLimit = 50;
  static const int minSessionCardLimit = 10;
  static const int maxSessionCardLimit = 200;

  // Dashboard settings
  static const String _bookProgressLimitKey = 'dashboard_book_progress_limit';
  static const int defaultBookProgressLimit = 5;
  static const int minBookProgressLimit = 3;
  static const int maxBookProgressLimit = 15;

  // Dictionary settings
  static const String _systemDictionaryEnabledPrefix =
      'system_dictionary_enabled_';

  // Reader settings
  static const String _readerFontSizeKey = 'reader_font_size';
  static const double defaultReaderFontSize = 18.0;
  static const double minReaderFontSize = 12.0;
  static const double maxReaderFontSize = 32.0;

  // Term-edit Sentences tab
  static const String _termSentencesFontSizeKey = 'term_sentences_font_size';
  static const double defaultTermSentencesFontSize = 16.0;
  static const double minTermSentencesFontSize = 12.0;
  static const double maxTermSentencesFontSize = 32.0;

  // LibreTranslate settings
  static const String _libreTranslateUrlKey = 'libretranslate_url';
  static const String _libreTranslateApiKeyKey = 'libretranslate_api_key';
  static const String defaultLibreTranslateUrl =
      AppConstants.defaultLibreTranslateUrl;

  // AI settings
  static const String _aiApiKeyKey = 'ai_api_key';
  static const String _aiModelKey = 'ai_model';
  static const String _aiApiUrlKey = 'ai_api_url';
  static const String _aiProviderKey = 'ai_provider';
  static const String aiProviderAuto = 'auto';
  static const String aiProviderOpenAiCompatible = 'openai_compatible';
  static const String aiProviderAnthropic = 'anthropic';
  static const String aiProviderOllama = 'ollama';
  static const String defaultAiModel = 'gpt-4.1-mini';
  static const String defaultAiApiUrl =
      'https://api.openai.com/v1/chat/completions';
  static const String _aiAutoFetchIpaKey = 'ai_auto_fetch_ipa';
  static const String _aiAutoTranslateKey = 'ai_auto_translate';

  // Dictionary WebView theming
  static const String _dictionaryDarkenPagesKey = 'dictionary_darken_pages';
  static const String _dictionaryCoverNavigationKey =
      'dictionary_cover_navigation';

  // Custom database path
  static const String _customDbPathKey = 'custom_db_path';

  // Backup timestamps
  static const String _googleDriveLastBackupKey = 'google_drive_last_backup';
  static const String _icloudLastBackupKey = 'icloud_last_backup';
  static const String _lastRestoreKey = 'last_restore';

  Future<String?> getDeepLApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_deepLApiKeyKey);
  }

  Future<void> setDeepLApiKey(String? apiKey) async {
    final prefs = await SharedPreferences.getInstance();
    if (apiKey == null || apiKey.isEmpty) {
      await prefs.remove(_deepLApiKeyKey);
    } else {
      await prefs.setString(_deepLApiKeyKey, apiKey);
    }
  }

  Future<bool> isDeepLApiFree() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_deepLApiTypeKey) != 'pro';
  }

  Future<void> setDeepLApiFree(bool isFree) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_deepLApiTypeKey, isFree ? 'free' : 'pro');
  }

  Future<bool> hasDeepLApiKey() async {
    final key = await getDeepLApiKey();
    return key != null && key.isNotEmpty;
  }

  Future<String> getTargetLang() async {
    final prefs = await SharedPreferences.getInstance();
    // Migrate from old DeepL-specific key if new key is absent.
    if (!prefs.containsKey(_targetLangKey) &&
        prefs.containsKey(_deepLTargetLangKey)) {
      final legacy = prefs.getString(_deepLTargetLangKey)!;
      await prefs.setString(_targetLangKey, legacy);
      await prefs.remove(_deepLTargetLangKey);
      return legacy;
    }
    return prefs.getString(_targetLangKey) ?? defaultTargetLang;
  }

  Future<void> setTargetLang(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_targetLangKey, langCode);
  }

  // Review / FSRS settings

  /// Desired retention rate passed to the FSRS scheduler (clamped to a sane
  /// range). Higher values schedule reviews more often for stronger recall.
  Future<double> getDesiredRetention() async {
    final prefs = await SharedPreferences.getInstance();
    final value =
        prefs.getDouble(_desiredRetentionKey) ?? defaultDesiredRetention;
    return value.clamp(minDesiredRetention, maxDesiredRetention);
  }

  Future<void> setDesiredRetention(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(
      _desiredRetentionKey,
      value.clamp(minDesiredRetention, maxDesiredRetention),
    );
  }

  /// Maximum number of brand-new cards introduced into review per day.
  /// `0` means no limit.
  Future<int> getNewCardsPerDay() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_newCardsPerDayKey) ?? defaultNewCardsPerDay;
    return value.clamp(0, maxNewCardsPerDay);
  }

  Future<void> setNewCardsPerDay(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_newCardsPerDayKey, value.clamp(0, maxNewCardsPerDay));
  }

  /// Maximum number of cards served in a single review session.
  /// `0` means no limit.
  Future<int> getSessionCardLimit() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_sessionCardLimitKey) ?? defaultSessionCardLimit;
    return _clampSessionCardLimit(value);
  }

  Future<void> setSessionCardLimit(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_sessionCardLimitKey, _clampSessionCardLimit(value));
  }

  /// `0` (unlimited) is preserved; every other value is pulled into range.
  static int _clampSessionCardLimit(int value) =>
      value <= 0 ? 0 : value.clamp(minSessionCardLimit, maxSessionCardLimit);

  /// Number of books shown by the dashboard's Reading progress widget.
  Future<int> getBookProgressLimit() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_bookProgressLimitKey) ?? defaultBookProgressLimit;
    return value.clamp(minBookProgressLimit, maxBookProgressLimit);
  }

  Future<void> setBookProgressLimit(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _bookProgressLimitKey,
      value.clamp(minBookProgressLimit, maxBookProgressLimit),
    );
  }

  /// Whether the virtual System Dictionary entry is offered for a language.
  /// A missing key means on. Local only: not backed up, not synced.
  Future<bool> getSystemDictionaryEnabled(String languageId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_systemDictionaryEnabledPrefix$languageId') ?? true;
  }

  Future<void> setSystemDictionaryEnabled(String languageId, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_systemDictionaryEnabledPrefix$languageId', value);
  }

  /// Font size shared by the reader and the text editor.
  Future<double> getReaderFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getDouble(_readerFontSizeKey) ?? defaultReaderFontSize;
    return value.clamp(minReaderFontSize, maxReaderFontSize);
  }

  Future<void> setReaderFontSize(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(
      _readerFontSizeKey,
      value.clamp(minReaderFontSize, maxReaderFontSize),
    );
  }

  /// Font size of the example sentences on the term-edit Sentences tab.
  Future<double> getTermSentencesFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getDouble(_termSentencesFontSizeKey) ??
        defaultTermSentencesFontSize;
    return value.clamp(minTermSentencesFontSize, maxTermSentencesFontSize);
  }

  Future<void> setTermSentencesFontSize(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(
      _termSentencesFontSizeKey,
      value.clamp(minTermSentencesFontSize, maxTermSentencesFontSize),
    );
  }

  // Window size persistence

  Future<double> getWindowWidth() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_windowWidthKey) ?? defaultWindowWidth;
  }

  Future<double> getWindowHeight() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_windowHeightKey) ?? defaultWindowHeight;
  }

  Future<bool> getWindowMaximized() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_windowMaximizedKey) ?? false;
  }

  // LibreTranslate settings

  Future<String?> getLibreTranslateUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_libreTranslateUrlKey) ?? defaultLibreTranslateUrl;
  }

  Future<void> setLibreTranslateUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.isEmpty) {
      await prefs.remove(_libreTranslateUrlKey);
    } else {
      await prefs.setString(_libreTranslateUrlKey, url);
    }
  }

  Future<String?> getLibreTranslateApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_libreTranslateApiKeyKey);
  }

  Future<void> setLibreTranslateApiKey(String? apiKey) async {
    final prefs = await SharedPreferences.getInstance();
    if (apiKey == null || apiKey.isEmpty) {
      await prefs.remove(_libreTranslateApiKeyKey);
    } else {
      await prefs.setString(_libreTranslateApiKeyKey, apiKey);
    }
  }

  Future<bool> hasLibreTranslateApiKey() async {
    final key = await getLibreTranslateApiKey();
    return key != null && key.isNotEmpty;
  }

  // AI settings

  Future<String?> getAiApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_aiApiKeyKey);
  }

  Future<void> setAiApiKey(String? apiKey) async {
    final prefs = await SharedPreferences.getInstance();
    if (apiKey == null || apiKey.isEmpty) {
      await prefs.remove(_aiApiKeyKey);
    } else {
      await prefs.setString(_aiApiKeyKey, apiKey);
    }
  }

  Future<String> getAiModel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_aiModelKey) ?? defaultAiModel;
  }

  Future<void> setAiModel(String? model) async {
    final prefs = await SharedPreferences.getInstance();
    if (model == null || model.isEmpty) {
      await prefs.remove(_aiModelKey);
    } else {
      await prefs.setString(_aiModelKey, model);
    }
  }

  Future<String> getAiApiUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_aiApiUrlKey) ?? defaultAiApiUrl;
  }

  Future<void> setAiApiUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.isEmpty) {
      await prefs.remove(_aiApiUrlKey);
    } else {
      await prefs.setString(_aiApiUrlKey, url);
    }
  }

  Future<String> getAiProvider() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_aiProviderKey) ?? aiProviderAuto;
  }

  Future<void> setAiProvider(String? provider) async {
    final prefs = await SharedPreferences.getInstance();
    if (provider == null || provider.isEmpty) {
      await prefs.remove(_aiProviderKey);
    } else {
      await prefs.setString(_aiProviderKey, provider);
    }
  }

  Future<bool> getAiAutoFetchIpa() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_aiAutoFetchIpaKey) ?? false;
  }

  Future<void> setAiAutoFetchIpa(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_aiAutoFetchIpaKey, value);
  }

  Future<bool> getAiAutoTranslate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_aiAutoTranslateKey) ?? false;
  }

  Future<void> setAiAutoTranslate(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_aiAutoTranslateKey, value);
  }

  Future<bool> getDictionaryDarkenPages() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_dictionaryDarkenPagesKey) ?? false;
  }

  Future<void> setDictionaryDarkenPages(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dictionaryDarkenPagesKey, value);
  }

  Future<bool> getDictionaryCoverNavigation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_dictionaryCoverNavigationKey) ?? false;
  }

  Future<void> setDictionaryCoverNavigation(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dictionaryCoverNavigationKey, value);
  }

  // Custom database path

  Future<String?> getCustomDbPath() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_customDbPathKey);
  }

  Future<void> setCustomDbPath(String? path) async {
    final prefs = await SharedPreferences.getInstance();
    if (path == null || path.isEmpty) {
      await prefs.remove(_customDbPathKey);
    } else {
      await prefs.setString(_customDbPathKey, path);
    }
  }

  // Backup timestamps

  Future<DateTime?> getGoogleDriveLastBackup() async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_googleDriveLastBackupKey);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  Future<void> setGoogleDriveLastBackup(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _googleDriveLastBackupKey,
      date.millisecondsSinceEpoch,
    );
  }

  Future<DateTime?> getICloudLastBackup() async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_icloudLastBackupKey);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  Future<void> setICloudLastBackup(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_icloudLastBackupKey, date.millisecondsSinceEpoch);
  }

  Future<DateTime?> getLastRestore() async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_lastRestoreKey);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  Future<void> setLastRestore(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastRestoreKey, date.millisecondsSinceEpoch);
  }

  // Sync settings

  static const String _syncServerUrlKey = 'sync_server_url';
  static const String _syncNicknameKey = 'sync_nickname';
  static const String _syncUserIdKey = 'sync_user_id';
  static const String _syncTokenKey = 'sync_token';
  static const String _syncDeviceIdKey = 'sync_device_id';
  static const String _syncLastPulledSeqKey = 'sync_last_pulled_seq';
  static const String _syncLastPushedAtKey = 'sync_last_pushed_at';

  Future<String?> getSyncServerUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_syncServerUrlKey);
  }

  Future<void> setSyncServerUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.isEmpty) {
      await prefs.remove(_syncServerUrlKey);
    } else {
      await prefs.setString(_syncServerUrlKey, url.trimRight().replaceAll(RegExp(r'/+$'), ''));
    }
  }

  Future<String?> getSyncNickname() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_syncNicknameKey);
  }

  Future<void> setSyncNickname(String? nickname) async {
    final prefs = await SharedPreferences.getInstance();
    if (nickname == null || nickname.isEmpty) {
      await prefs.remove(_syncNicknameKey);
      await prefs.remove(_syncUserIdKey); // invalidate cached UUID on nickname change
    } else {
      await prefs.setString(_syncNicknameKey, nickname.trim());
    }
  }

  Future<String?> getSyncUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_syncUserIdKey);
  }

  Future<void> setSyncUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_syncUserIdKey, userId);
  }

  Future<String?> getSyncToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_syncTokenKey);
  }

  Future<void> setSyncToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_syncTokenKey, token);
  }

  /// Returns a stable per-device UUID, generating one on first call.
  Future<String> getSyncDeviceId() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_syncDeviceIdKey);
    if (id == null) {
      id = _uuid.v4();
      await prefs.setString(_syncDeviceIdKey, id);
    }
    return id;
  }

  Future<int> getSyncLastPulledSeq() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_syncLastPulledSeqKey) ?? 0;
  }

  Future<void> setSyncLastPulledSeq(int seq) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_syncLastPulledSeqKey, seq);
  }

  Future<DateTime?> getSyncLastPushedAt() async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_syncLastPushedAtKey);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true) : null;
  }

  Future<void> setSyncLastPushedAt(DateTime dt) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_syncLastPushedAtKey, dt.millisecondsSinceEpoch);
  }

  Future<void> clearSyncState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_syncUserIdKey);
    await prefs.remove(_syncTokenKey);
    await prefs.remove(_syncLastPulledSeqKey);
    await prefs.remove(_syncLastPushedAtKey);
  }

  Future<void> saveWindowState({
    required double width,
    required double height,
    required bool isMaximized,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_windowWidthKey, width);
    await prefs.setDouble(_windowHeightKey, height);
    await prefs.setBool(_windowMaximizedKey, isMaximized);
  }
}
