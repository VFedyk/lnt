// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Language Nerd Tools';

  @override
  String get home => 'Головна';

  @override
  String get libraryTab => 'Бібліотека';

  @override
  String get texts => 'Тексти';

  @override
  String get textsFinished => 'Завершено';

  @override
  String get vocabulary => 'Словник';

  @override
  String get words => 'слів';

  @override
  String get stats => 'Статистика';

  @override
  String get detailedStats => 'Детальна статистика';

  @override
  String get languages => 'Мови';

  @override
  String get manageLanguages => 'Керування мовами';

  @override
  String get settings => 'Налаштування';

  @override
  String get cancel => 'Скасувати';

  @override
  String get save => 'Зберегти';

  @override
  String get delete => 'Видалити';

  @override
  String get edit => 'Редагувати';

  @override
  String get add => 'Додати';

  @override
  String get addTerm => 'Додати термін';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Повторити';

  @override
  String get create => 'Створити';

  @override
  String get import => 'Імпорт';

  @override
  String get export => 'Експорт';

  @override
  String get close => 'Закрити';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Ні';

  @override
  String get search => 'Пошук';

  @override
  String get loading => 'Завантаження...';

  @override
  String get error => 'Помилка';

  @override
  String get failedToLoadData => 'Не вдалося завантажити дані';

  @override
  String get success => 'Успіх';

  @override
  String get warning => 'Попередження';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get appLanguage => 'Мова застосунку';

  @override
  String get english => 'Англійська';

  @override
  String get ukrainian => 'Українська';

  @override
  String get deepLTranslation => 'Переклад DeepL';

  @override
  String get deepLApiKey => 'API ключ DeepL';

  @override
  String get deepLApiKeyHint => 'Отримайте API ключ на deepl.com/pro-api';

  @override
  String get apiType => 'Тип API';

  @override
  String get free => 'Безкоштовний';

  @override
  String get pro => 'Pro';

  @override
  String get freeApiLimit => 'Безкоштовний API: 500 000 символів/місяць';

  @override
  String get proApiPayPerUse => 'Pro API: Оплата за використання';

  @override
  String get targetLanguage => 'Цільова мова';

  @override
  String get languageForTranslations => 'Мова для перекладів';

  @override
  String get reviewSettings => 'Повторення';

  @override
  String get targetRetention => 'Цільове утримання';

  @override
  String get targetRetentionDescription =>
      'Вище утримання — частіші повторення й краще запам\'ятовування; нижче — менше повторень.';

  @override
  String get newCardsPerDay => 'Нових карток на день';

  @override
  String get newCardsPerDayDescription =>
      'Обмежує кількість нових слів, що потрапляють у повторення щодня. 0 — без обмежень.';

  @override
  String get sessionCardLimit => 'Карток за сесію';

  @override
  String get sessionCardLimitDescription =>
      'Обмежує кількість карток в одній сесії повторення. Лічильники до повторення в інших місцях і далі показують усе, що на черзі. 0 — без обмеження.';

  @override
  String get unlimited => 'Без обмежень';

  @override
  String get dashboardSettings => 'Головна';

  @override
  String get dictionarySettingsTitle => 'Сторінки словників';

  @override
  String get dictionaryDarkenPages => 'Затемнювати сторінки в темному режимі';

  @override
  String get dictionaryDarkenPagesHint =>
      'Інвертує кольори сторінки, коли застосунок використовує темну тему. Словники з власним CSS не змінюються.';

  @override
  String get dictionaryCoverNavigation =>
      'Ховати сторінки під час завантаження';

  @override
  String get dictionaryCoverNavigationHint =>
      'Також закриває сторінку під час переходу за посиланнями всередині словника, а не лише при першому відкритті.';

  @override
  String get readingProgressItems => 'Книг у «Прогресі читання»';

  @override
  String get readingProgressItemsDescription =>
      'Скільки книг показувати у віджеті «Прогрес читання» на головній.';

  @override
  String get libreTranslate => 'LibreTranslate';

  @override
  String get libreTranslateHint =>
      'Підключіться до сервера LibreTranslate для перекладів';

  @override
  String get libreTranslateServerUrl => 'URL сервера';

  @override
  String get libreTranslateApiKey => 'API ключ';

  @override
  String get libreTranslateApiKeyOptional =>
      'API ключ потрібен лише якщо сервер вимагає автентифікації';

  @override
  String get aiAssistant => 'AI помічник';

  @override
  String get aiApiKey => 'API ключ';

  @override
  String get aiModelName => 'Модель';

  @override
  String get aiApiUrl => 'API URL';

  @override
  String get aiApiKeyHint =>
      'Налаштуйте API ключ, модель і endpoint для AI-пояснень у Reader';

  @override
  String get aiProvider => 'Провайдер';

  @override
  String get aiProviderHint =>
      'OpenAI-compatible для локального Ollama /v1, або Ollama для /api/chat і /api/generate.';

  @override
  String get aiProviderAuto => 'Автовизначення';

  @override
  String get aiProviderOpenAiCompatible => 'OpenAI-compatible';

  @override
  String get aiProviderAnthropic => 'Anthropic';

  @override
  String get aiProviderOllama => 'Ollama';

  @override
  String get aiRefreshModels => 'Оновити список моделей';

  @override
  String get aiAutoFetchIpa => 'Автоматично отримувати МФА';

  @override
  String get aiAutoFetchIpaHint =>
      'Під час відкриття слова без транскрипції МФА';

  @override
  String get aiAutoTranslate => 'Автоматично перекладати за допомогою AI';

  @override
  String get aiAutoTranslateHint => 'Під час відкриття слова без перекладів';

  @override
  String get saveSettings => 'Зберегти налаштування';

  @override
  String get settingsSaved => 'Налаштування збережено';

  @override
  String get monthlyUsage => 'Місячне використання';

  @override
  String get couldNotLoadUsage => 'Не вдалося завантажити. Перевірте API ключ.';

  @override
  String get loadingUsage => 'Завантаження використання...';

  @override
  String charactersRemaining(String count) {
    return '$count символів залишилось';
  }

  @override
  String charactersUsed(String used, String limit) {
    return '$used / $limit символів';
  }

  @override
  String get noLanguagesYet => 'Мов ще немає';

  @override
  String get addLanguageToStart => 'Додайте мову, щоб почати';

  @override
  String get addLanguage => 'Додати мову';

  @override
  String get chooseLanguageToLearn => 'Оберіть мову, щоб почати навчання';

  @override
  String get searchLanguages => 'Пошук мов';

  @override
  String get popularLanguages => 'Популярні';

  @override
  String get allLanguages => 'Усі мови';

  @override
  String get noMatchingLanguages => 'Мов не знайдено';

  @override
  String get customLanguageSettings => 'Власні налаштування…';

  @override
  String languageAdded(String name) {
    return 'Мову «$name» додано';
  }

  @override
  String errorAddingLanguage(String error) {
    return 'Не вдалося додати мову: $error';
  }

  @override
  String get editLanguage => 'Редагувати мову';

  @override
  String get deleteLanguageQuestion => 'Видалити мову?';

  @override
  String deleteLanguageConfirm(String name) {
    return 'Це видалить \"$name\" та всі пов\'язані тексти, терміни та словники. Продовжити?';
  }

  @override
  String get totalTerms => 'Всього термінів';

  @override
  String get known => 'Відомі';

  @override
  String get unknown => 'Невідомі';

  @override
  String unknownWords(int count) {
    return '$count невідомих слів';
  }

  @override
  String unknownCharacters(int count) {
    return '$count невідомих символів';
  }

  @override
  String get completed => 'Завершено!';

  @override
  String get activityHeatmap => 'Активність';

  @override
  String get less => 'Менше';

  @override
  String get more => 'Більше';

  @override
  String get textsCompleted => 'Текстів завершено';

  @override
  String get wordsAdded => 'Слів додано';

  @override
  String get wordsReviewed => 'Слів повторено';

  @override
  String get noActivity => 'Немає активності';

  @override
  String get quickActions => 'Швидкі дії';

  @override
  String get addText => 'Додати текст';

  @override
  String get importVocabulary => 'Імпортувати словник';

  @override
  String get recentlyRead => 'Нещодавно прочитане';

  @override
  String get recentlyAdded => 'Нещодавно додане';

  @override
  String get noTextsReadYet => 'Ще не прочитано жодного тексту.';

  @override
  String get noTextsYetAddOne => 'Текстів ще немає. Додайте один, щоб почати!';

  @override
  String get trackAsBook => 'Відстежувати як книгу';

  @override
  String get trackAsBookHint => 'Показувати прогрес читання на головній';

  @override
  String get readingProgress => 'Прогрес читання';

  @override
  String get noBooksInProgress =>
      'Немає книг у процесі читання. Імпортуйте EPUB або позначте збірку як книгу.';

  @override
  String bookProgressChapters(int finished, int total) {
    return '$finished з $total розділів';
  }

  @override
  String get searchTexts => 'Пошук текстів...';

  @override
  String get searchTerms => 'Пошук термінів...';

  @override
  String get noCollectionsOrTexts => 'Немає колекцій чи текстів';

  @override
  String get allTextsCompleted => 'Всі тексти завершено!';

  @override
  String get showCompletedTexts => 'Показати завершені тексти';

  @override
  String get hideCompletedTexts => 'Сховати завершені тексти';

  @override
  String completedHidden(int count) {
    return '$count завершених сховано';
  }

  @override
  String get importFromUrl => 'Імпорт з URL';

  @override
  String get importTxt => 'Імпорт TXT';

  @override
  String get importEpub => 'Імпорт EPUB';

  @override
  String get importingEpub => 'Імпорт EPUB...';

  @override
  String get importComplete => 'Імпорт завершено';

  @override
  String get importFailedTitle => 'Помилка імпорту';

  @override
  String couldNotImportEpub(String error) {
    return 'Не вдалося імпортувати EPUB: $error';
  }

  @override
  String get newCollection => 'Нова колекція';

  @override
  String get moveToParentFolder => 'Перемістити вгору';

  @override
  String get editCollection => 'Редагувати колекцію';

  @override
  String get deleteCollection => 'Видалити колекцію?';

  @override
  String deleteCollectionConfirm(String name, int count) {
    return 'Видалити \"$name\" та $count текст(ів)?';
  }

  @override
  String deleteCollectionSimple(String name) {
    return 'Видалити \"$name\"?';
  }

  @override
  String get deleteText => 'Видалити текст?';

  @override
  String deleteTextConfirm(String title) {
    return 'Видалити \"$title\"?';
  }

  @override
  String get editText => 'Редагувати текст';

  @override
  String get title => 'Назва';

  @override
  String get textContent => 'Вміст тексту';

  @override
  String get setCover => 'Встановити обкладинку';

  @override
  String get addCover => 'Додати обкладинку';

  @override
  String get removeCover => 'Видалити обкладинку';

  @override
  String get pasteFromClipboard => 'Вставити з буфера обміну';

  @override
  String get noImageInClipboard => 'В буфері обміну немає зображення';

  @override
  String get noTermsFound => 'Термінів не знайдено';

  @override
  String get hideIgnored => 'Сховати ігноровані';

  @override
  String get addedAt => 'Додано';

  @override
  String get importCsv => 'Імпорт CSV';

  @override
  String get exportCsv => 'Експорт CSV';

  @override
  String get exportAnki => 'Експорт Anki';

  @override
  String get name => 'Назва';

  @override
  String get description => 'Опис';

  @override
  String get descriptionOptional => 'Опис (необов\'язково)';

  @override
  String get required => 'Обов\'язково';

  @override
  String get sortByName => 'За назвою';

  @override
  String get sortByDateAdded => 'За датою додавання';

  @override
  String get sortByLastRead => 'За останнім читанням';

  @override
  String get listView => 'Список';

  @override
  String get gridView => 'Сітка';

  @override
  String get switchToListView => 'Перейти до списку';

  @override
  String get switchToGridView => 'Перейти до сітки';

  @override
  String get url => 'URL';

  @override
  String get urlHint => 'https://example.com/article';

  @override
  String get fetchContent => 'Завантажити вміст';

  @override
  String get preview => 'Попередній перегляд';

  @override
  String wordsCount(int count) {
    return '$count слів';
  }

  @override
  String charactersCount(int count) {
    return '$count символів';
  }

  @override
  String get pleaseEnterUrl => 'Введіть URL';

  @override
  String get pleaseEnterTitle => 'Введіть назву';

  @override
  String get book => 'Книга';

  @override
  String get author => 'Автор';

  @override
  String get chapters => 'Розділи';

  @override
  String get totalParts => 'Всього частин';

  @override
  String get characters => 'Символів';

  @override
  String get notes => 'Примітки';

  @override
  String libraryTitle(String languageName) {
    return 'Бібліотека - $languageName';
  }

  @override
  String get sort => 'Сортувати';

  @override
  String textCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count текстів',
      few: '$count тексти',
      one: '1 текст',
    );
    return '$_temp0';
  }

  @override
  String unknownCount(int count) {
    return '$count невідомих';
  }

  @override
  String vocabularyTitle(String languageName) {
    return 'Словник - $languageName';
  }

  @override
  String exportedTerms(int count) {
    return 'Експортовано $count термінів';
  }

  @override
  String exportFailed(String error) {
    return 'Помилка експорту: $error';
  }

  @override
  String importedTerms(int count) {
    return 'Імпортовано $count термінів';
  }

  @override
  String importFailed(String error) {
    return 'Помилка імпорту: $error';
  }

  @override
  String get all => 'Всі';

  @override
  String get statusIgnored => 'Ігноровані';

  @override
  String get statusUnknown => 'Невідомі';

  @override
  String get statusLearning2 => 'Вивчення 2';

  @override
  String get statusLearning3 => 'Вивчення 3';

  @override
  String get statusLearning4 => 'Вивчення 4';

  @override
  String get statusKnown => 'Відомі';

  @override
  String get statusWellKnown => 'Добре відомі';

  @override
  String get reviewByStatus => 'Повторення за статусом';

  @override
  String get history => 'Історія';

  @override
  String get created => 'Створено';

  @override
  String get lastReviewed => 'Останнє повторення';

  @override
  String get neverReviewed => 'Ще не повторювалося';

  @override
  String get nextReview => 'Наступне повторення';

  @override
  String get statusChanges => 'Зміни статусу';

  @override
  String get reviews => 'Повторення';

  @override
  String get noHistoryYet => 'Ще немає історії';

  @override
  String get addDictionariesQuestion => 'Додати словники?';

  @override
  String addDictionariesPrompt(String name) {
    return 'Бажаєте додати словники для $name?';
  }

  @override
  String get later => 'Пізніше';

  @override
  String get addNow => 'Додати зараз';

  @override
  String dictionaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count словників',
      few: '$count словники',
      one: '1 словник',
    );
    return '$_temp0';
  }

  @override
  String get manageDictionaries => 'Керувати словниками';

  @override
  String get langArabic => 'Арабська';

  @override
  String get langBulgarian => 'Болгарська';

  @override
  String get langChineseMandarin => 'Китайська (мандаринська)';

  @override
  String get langCzech => 'Чеська';

  @override
  String get langDanish => 'Данська';

  @override
  String get langDutch => 'Нідерландська';

  @override
  String get langEnglish => 'Англійська';

  @override
  String get langEstonian => 'Естонська';

  @override
  String get langFinnish => 'Фінська';

  @override
  String get langFrench => 'Французька';

  @override
  String get langGerman => 'Німецька';

  @override
  String get langGreek => 'Грецька';

  @override
  String get langHebrew => 'Іврит';

  @override
  String get langHindi => 'Хінді';

  @override
  String get langHungarian => 'Угорська';

  @override
  String get langIndonesian => 'Індонезійська';

  @override
  String get langIrish => 'Ірландська';

  @override
  String get langItalian => 'Італійська';

  @override
  String get langJapanese => 'Японська';

  @override
  String get langKorean => 'Корейська';

  @override
  String get langLatvian => 'Латвійська';

  @override
  String get langLithuanian => 'Литовська';

  @override
  String get langNorwegian => 'Норвезька';

  @override
  String get langPolish => 'Польська';

  @override
  String get langPortuguese => 'Португальська';

  @override
  String get langRomanian => 'Румунська';

  @override
  String get langRussian => 'Російська';

  @override
  String get langSlovak => 'Словацька';

  @override
  String get langSlovenian => 'Словенська';

  @override
  String get langSpanish => 'Іспанська';

  @override
  String get langSwedish => 'Шведська';

  @override
  String get langThai => 'Тайська';

  @override
  String get langTurkish => 'Турецька';

  @override
  String get langUkrainian => 'Українська';

  @override
  String get langVietnamese => 'В\'єтнамська';

  @override
  String get langCantonese => 'Китайська (кантонська)';

  @override
  String get langLatin => 'Латинська';

  @override
  String get langAncientGreek => 'Давньогрецька';

  @override
  String get langSanskrit => 'Санскрит';

  @override
  String get langOldEnglish => 'Давньоанглійська';

  @override
  String get langOldNorse => 'Давньоскандинавська';

  @override
  String get langLiteraryChinese => 'Класична китайська';

  @override
  String get langEsperanto => 'Есперанто';

  @override
  String get langKlingon => 'Клінґонська';

  @override
  String get langGothic => 'Готська';

  @override
  String get langSumerian => 'Шумерська';

  @override
  String get langOldChurchSlavonic => 'Церковнослов\'янська';

  @override
  String get langQuenya => 'Квенья';

  @override
  String get langInterlingua => 'Інтерлінгва';

  @override
  String get langLojban => 'Ложбан';

  @override
  String get langSindarin => 'Синдарин';

  @override
  String get languageNameLabel => 'Назва мови';

  @override
  String get languageNameHint => 'напр., Іспанська, Японська, Китайська';

  @override
  String get languageCodeLabel => 'Код мови';

  @override
  String get languageCodeHint => 'напр., en, de, uk, ja';

  @override
  String get rightToLeftText => 'Текст справа наліво';

  @override
  String get rightToLeftHint => 'Для мов як Арабська, Іврит';

  @override
  String get showRomanization => 'Показувати романізацію';

  @override
  String get showRomanizationHint => 'Відображати вимову';

  @override
  String get systemDictionary => 'Системний словник';

  @override
  String get systemDictionaryHint =>
      'Шукати слова в словниках, встановлених на цьому пристрої';

  @override
  String get systemDictionaryFailed => 'Не вдалося відкрити системний словник';

  @override
  String get splitByCharacter => 'Розділяти за символами';

  @override
  String get splitByCharacterHint => 'Для Китайської, Японської (без пробілів)';

  @override
  String get addDictionariesAfterCreating =>
      'Додайте словники після створення мови';

  @override
  String errorLoadingTerms(String error) {
    return 'Помилка завантаження термінів: $error';
  }

  @override
  String errorLoadingLanguages(String error) {
    return 'Помилка завантаження мов: $error';
  }

  @override
  String get noDictionariesConfigured => 'Словники не налаштовані';

  @override
  String lookupWord(String word) {
    return 'Шукати \"$word\"';
  }

  @override
  String get selectionMode => 'Режим вибору';

  @override
  String get cancelSelection => 'Скасувати вибір';

  @override
  String get saveAsTerm => 'Зберегти як термін';

  @override
  String get assignForeignLanguage => 'Призначити іноземну мову';

  @override
  String get removeForeignMarking => 'Видалити позначку іноземного слова';

  @override
  String get noOtherLanguages => 'Інші мови не налаштовані';

  @override
  String get lookupInDictionary => 'Шукати у словнику';

  @override
  String get aiActions => 'AI дії';

  @override
  String get aiThinking => 'Обмірковую...';

  @override
  String get aiAnalyzing => 'Аналізую...';

  @override
  String get aiProcessing => 'Обробляю...';

  @override
  String get aiGenerating => 'Генерую...';

  @override
  String get aiFeatureUnavailable =>
      'AI не налаштовано. Додайте API ключ у Налаштуваннях.';

  @override
  String get explainMeaningInContext => 'Пояснити значення в контексті';

  @override
  String get explainGrammarInContext => 'Пояснити граматику в контексті';

  @override
  String get aiMeaningExplainFailed =>
      'Не вдалося пояснити значення в контексті';

  @override
  String get aiGrammarExplainFailed =>
      'Не вдалося пояснити граматику в контексті';

  @override
  String get showWordForms => 'Показати форми слова';

  @override
  String get aiWordFormsFailed => 'Не вдалося показати форми слова';

  @override
  String get translateWithAi => 'Перекласти за допомогою AI';

  @override
  String get aiTranslateFailed => 'Не вдалося перекласти за допомогою AI';

  @override
  String get ipa => 'МФА';

  @override
  String get getIpaWithAi => 'Отримати МФА за допомогою AI';

  @override
  String get aiIpaFailed => 'Не вдалося отримати транскрипцію МФА';

  @override
  String get pronounce => 'Вимовити';

  @override
  String get toggleLegend => 'Легенда';

  @override
  String get previousChapter => 'Попередній розділ';

  @override
  String get nextChapter => 'Наступний розділ';

  @override
  String get wordList => 'Список слів';

  @override
  String get fontSize => 'Розмір шрифту';

  @override
  String get decreaseFontSize => 'Зменшити шрифт';

  @override
  String get increaseFontSize => 'Збільшити шрифт';

  @override
  String get markAllKnown => 'Позначити все відомим';

  @override
  String get markedAsFinished => 'Позначено як завершене';

  @override
  String get markAsFinished => 'Позначити як завершене';

  @override
  String wordsSelected(int count) {
    return 'Вибрано $count слів. Натисніть + для збереження або пошук для перегляду.';
  }

  @override
  String get previewText => 'Попередній перегляд';

  @override
  String get done => 'Готово';

  @override
  String get markAllKnownQuestion => 'Позначити все відомим?';

  @override
  String get markAllKnownConfirm =>
      'Це позначить усі слова в цьому тексті як \"Добре відомі\". Продовжити?';

  @override
  String get markAll => 'Позначити все';

  @override
  String get allWordsMarkedKnown => 'Усі слова позначено як відомі';

  @override
  String get textMarkedFinished => 'Текст позначено як завершений';

  @override
  String get textMarkedInProgress => 'Текст позначено як незавершений';

  @override
  String get continueReading => 'Продовжити читання?';

  @override
  String continueReadingPrompt(String title) {
    return 'Бажаєте продовжити з наступним текстом?\n\n\"$title\"';
  }

  @override
  String get termsByStatus => 'Терміни за статусом';

  @override
  String get progressOverview => 'Огляд прогресу';

  @override
  String get retention => 'Утримання';

  @override
  String get retentionDescription =>
      'Частка повторень, які ви правильно згадали за останні 30 днів.';

  @override
  String retentionReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повторення',
      many: '$count повторень',
      few: '$count повторення',
      one: '1 повторення',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsYet => 'Ще немає повторень';

  @override
  String get reviewForecast => 'Прогноз повторень';

  @override
  String get nothingDueSoon => 'Найближчим часом нічого немає';

  @override
  String cardsDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count картки',
      many: '$count карток',
      few: '$count картки',
      one: '1 картка',
    );
    return '$_temp0';
  }

  @override
  String tooltipExampleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прикладу',
      many: '$count прикладів',
      few: '$count приклади',
      one: '1 приклад',
    );
    return '$_temp0';
  }

  @override
  String percentKnown(String percent) {
    return '$percent% відомо';
  }

  @override
  String get noTermsYet => 'Ще немає термінів';

  @override
  String get learning => 'Вивчення';

  @override
  String dictionariesTitle(String languageName) {
    return 'Словники - $languageName';
  }

  @override
  String get deleteDictionary => 'Видалити словник?';

  @override
  String deleteDictionaryConfirm(String name) {
    return 'Видалити \"$name\"?';
  }

  @override
  String get deactivate => 'Деактивувати';

  @override
  String get activate => 'Активувати';

  @override
  String get noDictionariesYet => 'Словників ще немає';

  @override
  String addDictionariesFor(String name) {
    return 'Додайте словники для $name';
  }

  @override
  String get addDictionary => 'Додати словник';

  @override
  String get editDictionary => 'Редагувати словник';

  @override
  String get help => 'Допомога';

  @override
  String get dictionaryHelp => 'Довідка словників';

  @override
  String get howToUse => 'Як використовувати:';

  @override
  String get dictionaryHelpStep1 => '1. Додайте URL словників для цієї мови';

  @override
  String get dictionaryHelpStep2 =>
      '2. Використовуйте ### як заповнювач для слова';

  @override
  String get dictionaryHelpStep3 => '3. Перетягуйте для зміни порядку';

  @override
  String get dictionaryHelpStep4 => '4. Перемикайте активний/неактивний';

  @override
  String get exampleUrls => 'Приклади URL:';

  @override
  String get gotIt => 'Зрозуміло';

  @override
  String get dictionaryName => 'Назва словника';

  @override
  String get dictionaryNameHint => 'напр., WordReference, Jisho';

  @override
  String get urlTemplate => 'Шаблон URL';

  @override
  String get urlTemplateHint => 'https://example.com/dict?word=###';

  @override
  String get urlTemplateHelper => 'Використовуйте ### як заповнювач для слова';

  @override
  String get urlMustContainPlaceholder => 'URL повинен містити ###';

  @override
  String get customCss => 'Власний CSS';

  @override
  String get customCssHelper => 'Вставляється на сторінку після завантаження';

  @override
  String get active => 'Активний';

  @override
  String get showInDictionaryLookupMenu => 'Показувати в меню пошуку';

  @override
  String get quickTemplates => 'Швидкі шаблони:';

  @override
  String get dictionaryLookup => 'Пошук у словнику';

  @override
  String get reload => 'Оновити';

  @override
  String get back => 'Назад';

  @override
  String get forward => 'Вперед';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String errorLoadingPage(String error) {
    return 'Помилка завантаження сторінки: $error';
  }

  @override
  String errorOpeningBrowser(String error) {
    return 'Помилка відкриття браузера: $error';
  }

  @override
  String get term => 'Термін';

  @override
  String useOriginal(String text) {
    return 'Використати оригінал: $text';
  }

  @override
  String original(String text) {
    return 'Оригінал: $text';
  }

  @override
  String get base => 'Базова форма: ';

  @override
  String get removeLink => 'Видалити зв\'язок';

  @override
  String get linkToBaseForm => 'Зв\'язати з базовою формою...';

  @override
  String forms(String forms) {
    return 'Форми: $forms';
  }

  @override
  String get status => 'Статус';

  @override
  String get language => 'Мова: ';

  @override
  String get translation => 'Переклад';

  @override
  String get translate => 'Перекласти';

  @override
  String get translateWithDeepL => 'Перекласти з DeepL';

  @override
  String get translateWithLibreTranslate => 'Перекласти з LibreTranslate';

  @override
  String get romanizationPronunciation => 'Романізація / Вимова';

  @override
  String get exampleSentence => 'Приклад речення';

  @override
  String get translationFailed =>
      'Помилка перекладу. Перевірте API ключ та налаштування.';

  @override
  String get translationAuthFailed =>
      'Невірний API ключ. Перевірте налаштування перекладу.';

  @override
  String get translationRateLimited =>
      'Перевищено ліміт запитів. Зачекайте і спробуйте знову.';

  @override
  String get translationNetworkError =>
      'Помилка мережі. Перевірте з\'єднання і спробуйте знову.';

  @override
  String get translationServerError =>
      'Помилка сервера перекладу. Спробуйте пізніше.';

  @override
  String languageNotSupported(String name) {
    return 'Мова \"$name\" не підтримується';
  }

  @override
  String get noDeepL => ' (без DeepL)';

  @override
  String get selectBaseForm => 'Обрати базову форму';

  @override
  String get noExistingTermsFound => 'Існуючих термінів не знайдено';

  @override
  String get createNewBaseTerm => 'Створити новий базовий термін';

  @override
  String get translationOptional => 'Переклад (необов\'язково)';

  @override
  String createTerm(String term) {
    return 'Створити \"$term\"';
  }

  @override
  String get statusLegendTitle => 'Легенда статусів';

  @override
  String get databaseSection => 'База даних';

  @override
  String get databasePath => 'Шлях до бази даних';

  @override
  String get openDatabaseDirectory => 'Відкрити директорію';

  @override
  String get changeDatabase => 'Змінити базу даних';

  @override
  String get restartRequired => 'Потрібен перезапуск';

  @override
  String get databaseChangedMessage =>
      'Базу даних змінено. Програма зараз закриється. Будь ласка, відкрийте її знову для використання нової бази даних.';

  @override
  String get posNoun => 'іменник';

  @override
  String get posVerb => 'дієслово';

  @override
  String get posAdjective => 'прикметник';

  @override
  String get posAdverb => 'прислівник';

  @override
  String get posPronoun => 'займенник';

  @override
  String get posPreposition => 'прийменник';

  @override
  String get posConjunction => 'сполучник';

  @override
  String get posInterjection => 'вигук';

  @override
  String get posArticle => 'артикль';

  @override
  String get posNumeral => 'числівник';

  @override
  String get posParticle => 'частка';

  @override
  String get posOther => 'інше';

  @override
  String get partOfSpeech => 'Частина мови';

  @override
  String get baseForm => 'Базова форма';

  @override
  String get meaning => 'Значення';

  @override
  String get addTranslation => 'Додати переклад';

  @override
  String get translations => 'Переклади';

  @override
  String get review => 'Повторення';

  @override
  String get keyboardHintContinue => 'Пробіл або Enter для продовження';

  @override
  String get showAnswer => 'Показати відповідь';

  @override
  String get rateAgain => 'Знову';

  @override
  String get rateHard => 'Складно';

  @override
  String get rateGood => 'Добре';

  @override
  String get rateEasy => 'Легко';

  @override
  String get noCardsDue => 'Немає карток для повторення';

  @override
  String get reviewComplete => 'Повторення завершено!';

  @override
  String reviewedCount(int count) {
    return 'Повторено $count карток';
  }

  @override
  String reviewProgress(int current, int total) {
    return '$current з $total';
  }

  @override
  String get refresh => 'Оновити';

  @override
  String get ignore => 'Ігнорувати';

  @override
  String get unignore => 'Не ігнорувати';

  @override
  String get markWellKnown => 'Позначити як добре відоме';

  @override
  String get flashcardReview => 'Повторення карток';

  @override
  String get flashcardReviewDescription =>
      'Повторюйте картки за методом інтервального повторення';

  @override
  String get statisticsDescription =>
      'Переглядайте прогрес словника та розподіл за статусами';

  @override
  String get cardsDue => 'Карток до повторення';

  @override
  String get reviewedToday => 'Повторено сьогодні';

  @override
  String get backupRestore => 'Резервне копіювання';

  @override
  String get backupToGoogleDrive => 'Зберегти в Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Відновити з Google Drive';

  @override
  String get backupToICloud => 'Зберегти в iCloud';

  @override
  String get restoreFromICloud => 'Відновити з iCloud';

  @override
  String lastBackup(String date) {
    return 'Останнє: $date';
  }

  @override
  String get noBackupYet => 'У iCloud резервну копію не знайдено';

  @override
  String lastBackupFromDevice(String date) {
    return 'З цього пристрою: $date';
  }

  @override
  String get neverBackedUpFromDevice => 'З цього пристрою ще не створювалось';

  @override
  String latestInICloud(String date) {
    return 'У iCloud: $date';
  }

  @override
  String lastRestore(String date) {
    return 'Відновлено: $date';
  }

  @override
  String get noRestoreYet => 'Ще не відновлювалось на цьому пристрої';

  @override
  String get backupSuccess => 'Резервне копіювання завершено';

  @override
  String get restoreSuccess => 'Відновлення завершено успішно.';

  @override
  String get restoreConfirmTitle => 'Відновити резервну копію?';

  @override
  String get restoreConfirmMessage =>
      'Це замінить усі поточні дані резервною копією. Цю дію неможливо скасувати. Продовжити?';

  @override
  String get restore => 'Відновити';

  @override
  String backupFailed(String error) {
    return 'Помилка резервного копіювання: $error';
  }

  @override
  String restoreFailed(String error) {
    return 'Помилка відновлення: $error';
  }

  @override
  String get noBackupFound => 'Резервну копію не знайдено';

  @override
  String get signInCancelled => 'Вхід скасовано';

  @override
  String get typingReview => 'Повторення введенням';

  @override
  String get typingSourceToTarget => 'Мова → Переклад';

  @override
  String get typingTargetToSource => 'Переклад → Мова';

  @override
  String get typingSourceToTargetDescription =>
      'Введіть переклад для кожного слова';

  @override
  String get typingTargetToSourceDescription =>
      'Введіть слово для кожного перекладу';

  @override
  String get typeYourAnswer => 'Введіть відповідь...';

  @override
  String get submit => 'Надіслати';

  @override
  String get correct => 'Правильно!';

  @override
  String get incorrect => 'Неправильно';

  @override
  String correctAnswerWas(String answer) {
    return 'Правильна відповідь: $answer';
  }

  @override
  String get noTranslationsToReview =>
      'Немає карток з перекладами для повторення';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів поспіль',
      few: '$count дні поспіль',
      one: '$count день поспіль',
    );
    return '$_temp0';
  }

  @override
  String activityPeriodSummary(int activeDays, int breakDays) {
    return '$activeDays днів з $breakDays вихідними';
  }

  @override
  String get dailyActivityChart => 'Щоденна активність (30 днів)';

  @override
  String get vocabularyGrowthChart => 'Зростання словникового запасу';

  @override
  String get statusDistributionChart => 'Слова за статусом';

  @override
  String chartTooltipDate(String date) {
    return '$date';
  }

  @override
  String chartTooltipReviews(int count) {
    return 'Повторення: $count';
  }

  @override
  String chartTooltipWordsAdded(int count) {
    return 'Додано слів: $count';
  }

  @override
  String chartTooltipTextsFinished(int count) {
    return 'Завершено текстів: $count';
  }

  @override
  String get multipleChoiceReview => 'Вибір з варіантів';

  @override
  String get multipleChoiceSourceToTarget => 'Вибір: Мова → Переклад';

  @override
  String get multipleChoiceTargetToSource => 'Вибір: Переклад → Мова';

  @override
  String get multipleChoiceSourceToTargetDescription =>
      'Оберіть правильний переклад для кожного слова';

  @override
  String get multipleChoiceTargetToSourceDescription =>
      'Оберіть правильне слово для кожного перекладу';

  @override
  String get multipleChoiceRomanization => 'Вибір з варіантів: Романізація';

  @override
  String get multipleChoiceRomanizationDescription =>
      'Виберіть правильну романізацію для кожного слова';

  @override
  String get writingPractice => 'Практика написання';

  @override
  String get writingPracticeDescription =>
      'Практикуйте написання ієрогліфів по пам\'яті';

  @override
  String get statusHistoryChart => 'Прогрес словника';

  @override
  String get noActivityInRange => 'Немає даних за цей період';

  @override
  String get rangeWeek => '7д';

  @override
  String get rangeMonth => '1м';

  @override
  String get range3Months => '3м';

  @override
  String get range6Months => '6м';

  @override
  String get rangeYear => '1р';

  @override
  String get rangeCustom => 'Довільно';

  @override
  String get radicalPractice => 'Практика радикалів';

  @override
  String get radicalPracticeDescription =>
      'Напишіть усі 214 базових ключів з перевіркою рисок';

  @override
  String get radicalPracticeTitle => '214 базових радикалів';

  @override
  String get allStrokes => 'Всі';

  @override
  String strokesN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n рисок',
      many: '$n рисок',
      few: '$n риски',
      one: '$n риска',
    );
    return '$_temp0';
  }

  @override
  String practicedNTimes(int n) {
    return 'Практик: $n×';
  }

  @override
  String radicalWritingTitle(String char) {
    return 'Написання: $char';
  }

  @override
  String get strokeDataLoadFailed =>
      'Не вдалося завантажити дані про риси цього ієрогліфа.';

  @override
  String strokeProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String mistakesCount(int n) {
    return 'Помилки: $n';
  }

  @override
  String get practiceComplete => 'Завершено!';

  @override
  String get practiceAgain => 'Ще раз';

  @override
  String get clozeReview => 'Клоуз-тест';

  @override
  String get clozeEasyMode => 'Легкий';

  @override
  String get clozeAdvancedMode => 'Складний';

  @override
  String get clozeEasyDescription => 'Оберіть пропущене слово з варіантів';

  @override
  String get clozeAdvancedDescription => 'Введіть пропущене слово з пам\'яті';

  @override
  String get noSentencesToReview => 'Немає карток із реченнями для повторення';

  @override
  String get noSentencesToReviewHint =>
      'Натисніть правою кнопкою на слово в читачі та оберіть «Зберегти речення», щоб додати контекстні речення для клоуз-тренування.';

  @override
  String get mineSentence => 'Зберегти речення';

  @override
  String get sentenceMined => 'Речення збережено для клоуз-тренування';

  @override
  String get sentenceAlreadyMined => 'Це речення вже збережено для цього слова';

  @override
  String get noSentenceFound => 'Речення в цій позиції не знайдено';

  @override
  String get importFromLink => 'Імпортувати з посилання';

  @override
  String get importingEllipsis => 'Імпортування…';

  @override
  String get noFolderRoot => 'Без теки (корінь)';

  @override
  String get selectCollection => 'Виберіть теку';

  @override
  String fetchFailed(String error) {
    return 'Не вдалося завантажити сторінку: $error';
  }

  @override
  String get openInReader => 'Відкрити в читачі після імпорту';

  @override
  String get reviewTextWords => 'Повторити слова тексту';

  @override
  String get scanningText => 'Сканування тексту…';

  @override
  String textReviewDue(int count) {
    return 'На черзі ($count)';
  }

  @override
  String textReviewPracticeAll(int count) {
    return 'Практика всіх ($count)';
  }

  @override
  String get textReviewPracticeNote => 'Не впливає на розклад';

  @override
  String get textReviewNoWords => 'Ще немає слів із цього тексту';

  @override
  String get practiceModeBanner =>
      'Режим практики — результати не зберігаються';

  @override
  String rereadSuggestionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова, які ви постійно забуваєте, є тут',
      many: '$count слів, які ви постійно забуваєте, є тут',
      few: '$count слова, які ви постійно забуваєте, є тут',
      one: '$count слово, яке ви постійно забуваєте, є тут',
    );
    return '$_temp0';
  }

  @override
  String rereadSuggestionBody(String title) {
    return 'Перечитайте «$title», щоб зустріти їх у контексті.';
  }

  @override
  String get openText => 'Відкрити текст';

  @override
  String get rereadOtherTexts => 'Інші тексти';

  @override
  String get sentences => 'Речення';

  @override
  String get addSentence => 'Додати речення';

  @override
  String get editSentence => 'Редагувати речення';

  @override
  String get deleteSentenceConfirm => 'Видалити це речення?';

  @override
  String get noSentencesYet => 'Ще немає речень';

  @override
  String get noSentencesYetHint =>
      'Додайте приклад речення, щоб бачити це слово в контексті.';

  @override
  String sentenceFromText(String title) {
    return 'З «$title»';
  }

  @override
  String get sentenceAddedManually => 'Додано вручну';

  @override
  String get useThisSentence => 'Використати це речення';

  @override
  String get sentenceCannotBeEmpty => 'Речення не може бути порожнім';

  @override
  String get newTermSentencesHint => 'Речення зберігаються разом зі словом.';

  @override
  String get discardChanges => 'Скасувати зміни?';

  @override
  String get discardChangesBody => 'Є незбережені зміни. Вийти без збереження?';

  @override
  String get languageTabGeneral => 'Загальні';

  @override
  String get languageTabAdvanced => 'Додатково';

  @override
  String get wordPatternLabel => 'Шаблон слова (regex)';

  @override
  String get wordPatternHint =>
      'Відповідає одному слову. Залиште порожнім для типового.';

  @override
  String get sentencePatternLabel => 'Шаблон кінця речення (regex)';

  @override
  String get sentencePatternHint =>
      'Відповідає розділовим знакам, що завершують речення. Залиште порожнім для типового.';

  @override
  String get resetToDefault => 'Скинути до типового';

  @override
  String invalidRegex(String message) {
    return 'Недійсний шаблон: $message';
  }

  @override
  String get regexMatchesEmpty =>
      'Шаблон не повинен збігатися з порожнім рядком';

  @override
  String get wordPatternIgnoredForCharSplit =>
      'Ігнорується, поки ввімкнено «Розділяти за символами».';

  @override
  String get advancedPatternsWarning =>
      'Зміна цих шаблонів впливає на те, як розбиваються всі тексти цією мовою. Індекси слів перебудовуються автоматично.';

  @override
  String get wordSegmentation => 'Сегментація слів (китайська)';

  @override
  String get wordSegmentationHint =>
      'Використовувати jieba для поділу тексту на слова замість окремих ієрогліфів. Рекомендовано для мандаринської.';
}
