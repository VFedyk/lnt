// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Language Nerd Tools';

  @override
  String get home => 'Home';

  @override
  String get libraryTab => 'Library';

  @override
  String get texts => 'Texts';

  @override
  String get textsFinished => 'Finished';

  @override
  String get vocabulary => 'Vocabulary';

  @override
  String get words => 'words';

  @override
  String get stats => 'Stats';

  @override
  String get detailedStats => 'Detailed stats';

  @override
  String get languages => 'Languages';

  @override
  String get manageLanguages => 'Manage languages';

  @override
  String get settings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get addTerm => 'Add Term';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Retry';

  @override
  String get create => 'Create';

  @override
  String get import => 'Import';

  @override
  String get export => 'Export';

  @override
  String get close => 'Close';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get search => 'Search';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get failedToLoadData => 'Failed to load data';

  @override
  String get success => 'Success';

  @override
  String get warning => 'Warning';

  @override
  String get confirm => 'Confirm';

  @override
  String get appLanguage => 'App Language';

  @override
  String get english => 'English';

  @override
  String get ukrainian => 'Ukrainian';

  @override
  String get deepLTranslation => 'DeepL Translation';

  @override
  String get deepLApiKey => 'DeepL API Key';

  @override
  String get deepLApiKeyHint => 'Get your API key from deepl.com/pro-api';

  @override
  String get apiType => 'API Type';

  @override
  String get free => 'Free';

  @override
  String get pro => 'Pro';

  @override
  String get freeApiLimit => 'Free API: 500,000 characters/month';

  @override
  String get proApiPayPerUse => 'Pro API: Pay per usage';

  @override
  String get targetLanguage => 'Target Language';

  @override
  String get languageForTranslations => 'Language for translations';

  @override
  String get reviewSettings => 'Review';

  @override
  String get targetRetention => 'Target retention';

  @override
  String get targetRetentionDescription =>
      'Higher retention schedules reviews more often for stronger recall; lower retention means fewer reviews.';

  @override
  String get newCardsPerDay => 'New cards per day';

  @override
  String get newCardsPerDayDescription =>
      'Caps how many new words enter review each day. Set to 0 for no limit.';

  @override
  String get sessionCardLimit => 'Cards per session';

  @override
  String get sessionCardLimitDescription =>
      'Caps how many cards a single review session serves. Due counts elsewhere still show everything that is due. Set to 0 for no limit.';

  @override
  String get unlimited => 'Unlimited';

  @override
  String get dashboardSettings => 'Home screen';

  @override
  String get dictionarySettingsTitle => 'Dictionary pages';

  @override
  String get dictionaryDarkenPages => 'Darken pages in dark mode';

  @override
  String get dictionaryDarkenPagesHint =>
      'Inverts page colors while the app uses a dark theme. Dictionaries with custom CSS are left unchanged.';

  @override
  String get dictionaryCoverNavigation => 'Hide pages while they load';

  @override
  String get dictionaryCoverNavigationHint =>
      'Also covers the page when following links inside a dictionary, not just on first open.';

  @override
  String get readingProgressItems => 'Books in Reading progress';

  @override
  String get readingProgressItemsDescription =>
      'How many books the Reading progress widget shows on the home screen.';

  @override
  String get libreTranslate => 'LibreTranslate';

  @override
  String get libreTranslateHint =>
      'Connect to a LibreTranslate server for translations';

  @override
  String get libreTranslateServerUrl => 'Server URL';

  @override
  String get libreTranslateApiKey => 'API Key';

  @override
  String get libreTranslateApiKeyOptional =>
      'API key is only required if the server needs authentication';

  @override
  String get aiAssistant => 'AI Assistant';

  @override
  String get aiApiKey => 'API Key';

  @override
  String get aiModelName => 'Model';

  @override
  String get aiApiUrl => 'API URL';

  @override
  String get aiApiKeyHint =>
      'Configure API key, model, and endpoint for AI explanations in Reader';

  @override
  String get aiProvider => 'Provider';

  @override
  String get aiProviderHint =>
      'Use OpenAI-compatible for local Ollama /v1 endpoints, or Ollama for /api/chat and /api/generate.';

  @override
  String get aiProviderAuto => 'Auto detect';

  @override
  String get aiProviderOpenAiCompatible => 'OpenAI-compatible';

  @override
  String get aiProviderAnthropic => 'Anthropic';

  @override
  String get aiProviderOllama => 'Ollama';

  @override
  String get aiRefreshModels => 'Refresh model list';

  @override
  String get aiAutoFetchIpa => 'Fetch IPA automatically';

  @override
  String get aiAutoFetchIpaHint =>
      'When opening a term that has no IPA transcription';

  @override
  String get aiAutoTranslate => 'Translate with AI automatically';

  @override
  String get aiAutoTranslateHint =>
      'When opening a term that has no translations';

  @override
  String get saveSettings => 'Save Settings';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get monthlyUsage => 'Monthly Usage';

  @override
  String get couldNotLoadUsage => 'Could not load usage. Check your API key.';

  @override
  String get loadingUsage => 'Loading usage...';

  @override
  String charactersRemaining(String count) {
    return '$count characters remaining';
  }

  @override
  String charactersUsed(String used, String limit) {
    return '$used / $limit characters';
  }

  @override
  String get noLanguagesYet => 'No Languages Yet';

  @override
  String get addLanguageToStart => 'Add a language to get started';

  @override
  String get addLanguage => 'Add Language';

  @override
  String get chooseLanguageToLearn => 'Choose a language to start learning';

  @override
  String get searchLanguages => 'Search languages';

  @override
  String get popularLanguages => 'Popular';

  @override
  String get allLanguages => 'All languages';

  @override
  String get noMatchingLanguages => 'No matching languages';

  @override
  String get customLanguageSettings => 'Custom settings…';

  @override
  String languageAdded(String name) {
    return '$name added';
  }

  @override
  String errorAddingLanguage(String error) {
    return 'Could not add language: $error';
  }

  @override
  String get editLanguage => 'Edit Language';

  @override
  String get deleteLanguageQuestion => 'Delete Language?';

  @override
  String deleteLanguageConfirm(String name) {
    return 'This will delete \"$name\" and all associated texts, terms, and dictionaries. Continue?';
  }

  @override
  String get totalTerms => 'Total Terms';

  @override
  String get known => 'Known';

  @override
  String get unknown => 'Unknown';

  @override
  String unknownWords(int count) {
    return '$count unknown words';
  }

  @override
  String unknownCharacters(int count) {
    return '$count unknown characters';
  }

  @override
  String get completed => 'Completed!';

  @override
  String get activityHeatmap => 'Activity';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get textsCompleted => 'Texts completed';

  @override
  String get wordsAdded => 'Words added';

  @override
  String get wordsReviewed => 'Words reviewed';

  @override
  String get noActivity => 'No activity';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get addText => 'Add Text';

  @override
  String get importVocabulary => 'Import Vocabulary';

  @override
  String get recentlyRead => 'Recently read';

  @override
  String get recentlyAdded => 'Recently added';

  @override
  String get noTextsReadYet => 'No texts read yet.';

  @override
  String get noTextsYetAddOne => 'No texts yet. Add one to get started!';

  @override
  String get trackAsBook => 'Track as book';

  @override
  String get trackAsBookHint => 'Show reading progress on the dashboard';

  @override
  String get readingProgress => 'Reading progress';

  @override
  String get noBooksInProgress =>
      'No books in progress. Import an EPUB or mark a collection as a book.';

  @override
  String bookProgressChapters(int finished, int total) {
    return '$finished of $total chapters';
  }

  @override
  String get searchTexts => 'Search texts...';

  @override
  String get searchTerms => 'Search terms...';

  @override
  String get noCollectionsOrTexts => 'No collections or texts';

  @override
  String get allTextsCompleted => 'All texts completed!';

  @override
  String get showCompletedTexts => 'Show completed texts';

  @override
  String get hideCompletedTexts => 'Hide completed texts';

  @override
  String completedHidden(int count) {
    return '$count completed hidden';
  }

  @override
  String get importFromUrl => 'Import from URL';

  @override
  String get importTxt => 'Import TXT';

  @override
  String get importEpub => 'Import EPUB';

  @override
  String get importingEpub => 'Importing EPUB...';

  @override
  String get importComplete => 'Import Complete';

  @override
  String get importFailedTitle => 'Import Failed';

  @override
  String couldNotImportEpub(String error) {
    return 'Could not import EPUB: $error';
  }

  @override
  String get newCollection => 'New Collection';

  @override
  String get moveToParentFolder => 'Move to parent';

  @override
  String get editCollection => 'Edit Collection';

  @override
  String get deleteCollection => 'Delete Collection?';

  @override
  String deleteCollectionConfirm(String name, int count) {
    return 'Delete \"$name\" and its $count text(s)?';
  }

  @override
  String deleteCollectionSimple(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get deleteText => 'Delete Text?';

  @override
  String deleteTextConfirm(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get editText => 'Edit Text';

  @override
  String get title => 'Title';

  @override
  String get textContent => 'Text Content';

  @override
  String get setCover => 'Set Cover';

  @override
  String get addCover => 'Add Cover';

  @override
  String get removeCover => 'Remove Cover';

  @override
  String get pasteFromClipboard => 'Paste from Clipboard';

  @override
  String get noImageInClipboard => 'No image found in clipboard';

  @override
  String get noTermsFound => 'No terms found';

  @override
  String get hideIgnored => 'Hide ignored';

  @override
  String get addedAt => 'Added';

  @override
  String get importCsv => 'Import CSV';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get exportAnki => 'Export Anki';

  @override
  String get name => 'Name';

  @override
  String get description => 'Description';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get required => 'Required';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByDateAdded => 'Date Added';

  @override
  String get sortByLastRead => 'Last Read';

  @override
  String get listView => 'List view';

  @override
  String get gridView => 'Grid view';

  @override
  String get switchToListView => 'Switch to list view';

  @override
  String get switchToGridView => 'Switch to grid view';

  @override
  String get url => 'URL';

  @override
  String get urlHint => 'https://example.com/article';

  @override
  String get fetchContent => 'Fetch content';

  @override
  String get preview => 'Preview';

  @override
  String wordsCount(int count) {
    return '$count words';
  }

  @override
  String charactersCount(int count) {
    return '$count characters';
  }

  @override
  String get pleaseEnterUrl => 'Please enter a URL';

  @override
  String get pleaseEnterTitle => 'Please enter a title';

  @override
  String get book => 'Book';

  @override
  String get author => 'Author';

  @override
  String get chapters => 'Chapters';

  @override
  String get totalParts => 'Total parts';

  @override
  String get characters => 'Characters';

  @override
  String get notes => 'Notes';

  @override
  String libraryTitle(String languageName) {
    return 'Library - $languageName';
  }

  @override
  String get sort => 'Sort';

  @override
  String textCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count texts',
      one: '1 text',
    );
    return '$_temp0';
  }

  @override
  String unknownCount(int count) {
    return '$count unknown';
  }

  @override
  String vocabularyTitle(String languageName) {
    return 'Vocabulary - $languageName';
  }

  @override
  String exportedTerms(int count) {
    return 'Exported $count terms';
  }

  @override
  String exportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String importedTerms(int count) {
    return 'Imported $count terms';
  }

  @override
  String importFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get all => 'All';

  @override
  String get statusIgnored => 'Ignored';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get statusLearning2 => 'Learning 2';

  @override
  String get statusLearning3 => 'Learning 3';

  @override
  String get statusLearning4 => 'Learning 4';

  @override
  String get statusKnown => 'Known';

  @override
  String get statusWellKnown => 'Well Known';

  @override
  String get reviewByStatus => 'Review by status';

  @override
  String get history => 'History';

  @override
  String get created => 'Created';

  @override
  String get lastReviewed => 'Last reviewed';

  @override
  String get neverReviewed => 'Never reviewed';

  @override
  String get nextReview => 'Next review';

  @override
  String get statusChanges => 'Status changes';

  @override
  String get reviews => 'Reviews';

  @override
  String get noHistoryYet => 'No history yet';

  @override
  String get addDictionariesQuestion => 'Add Dictionaries?';

  @override
  String addDictionariesPrompt(String name) {
    return 'Would you like to add dictionaries for $name?';
  }

  @override
  String get later => 'Later';

  @override
  String get addNow => 'Add Now';

  @override
  String dictionaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dictionaries',
      one: '1 dictionary',
    );
    return '$_temp0';
  }

  @override
  String get manageDictionaries => 'Manage Dictionaries';

  @override
  String get langArabic => 'Arabic';

  @override
  String get langBulgarian => 'Bulgarian';

  @override
  String get langChineseMandarin => 'Chinese (Mandarin)';

  @override
  String get langCzech => 'Czech';

  @override
  String get langDanish => 'Danish';

  @override
  String get langDutch => 'Dutch';

  @override
  String get langEnglish => 'English';

  @override
  String get langEstonian => 'Estonian';

  @override
  String get langFinnish => 'Finnish';

  @override
  String get langFrench => 'French';

  @override
  String get langGerman => 'German';

  @override
  String get langGreek => 'Greek';

  @override
  String get langHebrew => 'Hebrew';

  @override
  String get langHindi => 'Hindi';

  @override
  String get langHungarian => 'Hungarian';

  @override
  String get langIndonesian => 'Indonesian';

  @override
  String get langIrish => 'Irish';

  @override
  String get langItalian => 'Italian';

  @override
  String get langJapanese => 'Japanese';

  @override
  String get langKorean => 'Korean';

  @override
  String get langLatvian => 'Latvian';

  @override
  String get langLithuanian => 'Lithuanian';

  @override
  String get langNorwegian => 'Norwegian';

  @override
  String get langPolish => 'Polish';

  @override
  String get langPortuguese => 'Portuguese';

  @override
  String get langRomanian => 'Romanian';

  @override
  String get langRussian => 'Russian';

  @override
  String get langSlovak => 'Slovak';

  @override
  String get langSlovenian => 'Slovenian';

  @override
  String get langSpanish => 'Spanish';

  @override
  String get langSwedish => 'Swedish';

  @override
  String get langThai => 'Thai';

  @override
  String get langTurkish => 'Turkish';

  @override
  String get langUkrainian => 'Ukrainian';

  @override
  String get langVietnamese => 'Vietnamese';

  @override
  String get langCantonese => 'Chinese (Cantonese)';

  @override
  String get langLatin => 'Latin';

  @override
  String get langAncientGreek => 'Ancient Greek';

  @override
  String get langSanskrit => 'Sanskrit';

  @override
  String get langOldEnglish => 'Old English';

  @override
  String get langOldNorse => 'Old Norse';

  @override
  String get langLiteraryChinese => 'Literary Chinese';

  @override
  String get langEsperanto => 'Esperanto';

  @override
  String get langKlingon => 'Klingon';

  @override
  String get langGothic => 'Gothic';

  @override
  String get langSumerian => 'Sumerian';

  @override
  String get langOldChurchSlavonic => 'Old Church Slavonic';

  @override
  String get langQuenya => 'Quenya';

  @override
  String get langInterlingua => 'Interlingua';

  @override
  String get langLojban => 'Lojban';

  @override
  String get langSindarin => 'Sindarin';

  @override
  String get languageNameLabel => 'Language Name';

  @override
  String get languageNameHint => 'e.g., Spanish, Japanese, Chinese';

  @override
  String get languageCodeLabel => 'Language Code';

  @override
  String get languageCodeHint => 'e.g., en, de, uk, ja';

  @override
  String get rightToLeftText => 'Right-to-Left Text';

  @override
  String get rightToLeftHint => 'For languages like Arabic, Hebrew';

  @override
  String get showRomanization => 'Show Romanization';

  @override
  String get showRomanizationHint => 'Display pronunciation guide';

  @override
  String get systemDictionary => 'System Dictionary';

  @override
  String get systemDictionaryHint =>
      'Look up words in the dictionaries installed on this device';

  @override
  String get systemDictionaryFailed => 'Could not open the System Dictionary';

  @override
  String get splitByCharacter => 'Split by Character';

  @override
  String get splitByCharacterHint => 'For Chinese, Japanese (no spaces)';

  @override
  String get addDictionariesAfterCreating =>
      'Add dictionaries after creating the language';

  @override
  String errorLoadingTerms(String error) {
    return 'Error loading terms: $error';
  }

  @override
  String errorLoadingLanguages(String error) {
    return 'Error loading languages: $error';
  }

  @override
  String get noDictionariesConfigured => 'No dictionaries configured';

  @override
  String lookupWord(String word) {
    return 'Lookup \"$word\"';
  }

  @override
  String get selectionMode => 'Selection mode';

  @override
  String get cancelSelection => 'Cancel Selection';

  @override
  String get saveAsTerm => 'Save as Term';

  @override
  String get assignForeignLanguage => 'Assign foreign language';

  @override
  String get removeForeignMarking => 'Remove foreign marking';

  @override
  String get noOtherLanguages => 'No other languages configured';

  @override
  String get lookupInDictionary => 'Lookup in Dictionary';

  @override
  String get aiActions => 'AI actions';

  @override
  String get aiThinking => 'Thinking...';

  @override
  String get aiAnalyzing => 'Analyzing...';

  @override
  String get aiProcessing => 'Processing...';

  @override
  String get aiGenerating => 'Generating...';

  @override
  String get aiFeatureUnavailable =>
      'AI is not configured. Add API key in Settings.';

  @override
  String get explainMeaningInContext => 'Explain meaning in context';

  @override
  String get explainGrammarInContext => 'Explain grammar in context';

  @override
  String get aiMeaningExplainFailed => 'Could not explain meaning in context';

  @override
  String get aiGrammarExplainFailed => 'Could not explain grammar in context';

  @override
  String get showWordForms => 'Show word forms';

  @override
  String get aiWordFormsFailed => 'Could not show word forms';

  @override
  String get translateWithAi => 'Translate with AI';

  @override
  String get aiTranslateFailed => 'Could not translate with AI';

  @override
  String get ipa => 'IPA';

  @override
  String get getIpaWithAi => 'Get IPA with AI';

  @override
  String get aiIpaFailed => 'Could not get IPA transcription';

  @override
  String get pronounce => 'Pronounce';

  @override
  String get toggleLegend => 'Toggle Legend';

  @override
  String get previousChapter => 'Previous chapter';

  @override
  String get nextChapter => 'Next chapter';

  @override
  String get wordList => 'Word List';

  @override
  String get fontSize => 'Font Size';

  @override
  String get decreaseFontSize => 'Decrease font size';

  @override
  String get increaseFontSize => 'Increase font size';

  @override
  String get markAllKnown => 'Mark All Known';

  @override
  String get markedAsFinished => 'Marked as Finished';

  @override
  String get markAsFinished => 'Mark as Finished';

  @override
  String wordsSelected(int count) {
    return '$count word(s) selected. Tap + to save as term or tap search to lookup.';
  }

  @override
  String get previewText => 'Preview Text';

  @override
  String get done => 'Done';

  @override
  String get markAllKnownQuestion => 'Mark All Known?';

  @override
  String get markAllKnownConfirm =>
      'This will mark all words in this text as \"Well Known\". Continue?';

  @override
  String get markAll => 'Mark All';

  @override
  String get allWordsMarkedKnown => 'All words marked as known';

  @override
  String get textMarkedFinished => 'Text marked as finished';

  @override
  String get textMarkedInProgress => 'Text marked as in progress';

  @override
  String get continueReading => 'Continue Reading?';

  @override
  String continueReadingPrompt(String title) {
    return 'Would you like to continue with the next text?\n\n\"$title\"';
  }

  @override
  String get termsByStatus => 'Terms by Status';

  @override
  String get progressOverview => 'Progress Overview';

  @override
  String get retention => 'Retention';

  @override
  String get retentionDescription =>
      'Share of reviews you recalled correctly over the last 30 days.';

  @override
  String retentionReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get reviewForecast => 'Review forecast';

  @override
  String get nothingDueSoon => 'Nothing due soon';

  @override
  String cardsDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '1 card',
    );
    return '$_temp0';
  }

  @override
  String tooltipExampleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count examples',
      one: '1 example',
    );
    return '$_temp0';
  }

  @override
  String percentKnown(String percent) {
    return '$percent% Known';
  }

  @override
  String get noTermsYet => 'No terms yet';

  @override
  String get learning => 'Learning';

  @override
  String dictionariesTitle(String languageName) {
    return 'Dictionaries - $languageName';
  }

  @override
  String get deleteDictionary => 'Delete Dictionary?';

  @override
  String deleteDictionaryConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get deactivate => 'Deactivate';

  @override
  String get activate => 'Activate';

  @override
  String get noDictionariesYet => 'No dictionaries yet';

  @override
  String addDictionariesFor(String name) {
    return 'Add dictionaries for $name';
  }

  @override
  String get addDictionary => 'Add Dictionary';

  @override
  String get editDictionary => 'Edit Dictionary';

  @override
  String get help => 'Help';

  @override
  String get dictionaryHelp => 'Dictionary Help';

  @override
  String get howToUse => 'How to use:';

  @override
  String get dictionaryHelpStep1 => '1. Add dictionary URLs for this language';

  @override
  String get dictionaryHelpStep2 => '2. Use ### as placeholder for the word';

  @override
  String get dictionaryHelpStep3 => '3. Drag to reorder dictionaries';

  @override
  String get dictionaryHelpStep4 => '4. Toggle active/inactive';

  @override
  String get exampleUrls => 'Example URLs:';

  @override
  String get gotIt => 'Got it';

  @override
  String get dictionaryName => 'Dictionary Name';

  @override
  String get dictionaryNameHint => 'e.g., WordReference, Jisho';

  @override
  String get urlTemplate => 'URL Template';

  @override
  String get urlTemplateHint => 'https://example.com/dict?word=###';

  @override
  String get urlTemplateHelper => 'Use ### as placeholder for the word';

  @override
  String get urlMustContainPlaceholder => 'URL must contain ###';

  @override
  String get customCss => 'Custom CSS';

  @override
  String get customCssHelper => 'Injected into each page after it loads';

  @override
  String get active => 'Active';

  @override
  String get showInDictionaryLookupMenu => 'Show in dictionary lookup menu';

  @override
  String get quickTemplates => 'Quick Templates:';

  @override
  String get dictionaryLookup => 'Dictionary Lookup';

  @override
  String get reload => 'Reload';

  @override
  String get back => 'Back';

  @override
  String get forward => 'Forward';

  @override
  String get openInBrowser => 'Open in Browser';

  @override
  String errorLoadingPage(String error) {
    return 'Error loading page: $error';
  }

  @override
  String errorOpeningBrowser(String error) {
    return 'Error opening browser: $error';
  }

  @override
  String get term => 'Term';

  @override
  String useOriginal(String text) {
    return 'Use original: $text';
  }

  @override
  String original(String text) {
    return 'Original: $text';
  }

  @override
  String get base => 'Base: ';

  @override
  String get removeLink => 'Remove link';

  @override
  String get linkToBaseForm => 'Link to base form...';

  @override
  String forms(String forms) {
    return 'Forms: $forms';
  }

  @override
  String get status => 'Status';

  @override
  String get language => 'Language: ';

  @override
  String get translation => 'Translation';

  @override
  String get translate => 'Translate';

  @override
  String get translateWithDeepL => 'Translate with DeepL';

  @override
  String get translateWithLibreTranslate => 'Translate with LibreTranslate';

  @override
  String get romanizationPronunciation => 'Romanization / Pronunciation';

  @override
  String get exampleSentence => 'Example Sentence';

  @override
  String get translationFailed =>
      'Translation failed. Check your API key and settings.';

  @override
  String get translationAuthFailed =>
      'Invalid API key. Check your translation settings.';

  @override
  String get translationRateLimited =>
      'Rate limited. Please wait and try again.';

  @override
  String get translationNetworkError =>
      'Network error. Check your connection and try again.';

  @override
  String get translationServerError =>
      'Translation server error. Try again later.';

  @override
  String languageNotSupported(String name) {
    return 'Language \"$name\" is not supported';
  }

  @override
  String get noDeepL => ' (no DeepL)';

  @override
  String get selectBaseForm => 'Select Base Form';

  @override
  String get noExistingTermsFound => 'No existing terms found';

  @override
  String get createNewBaseTerm => 'Create new base term';

  @override
  String get translationOptional => 'Translation (optional)';

  @override
  String createTerm(String term) {
    return 'Create \"$term\"';
  }

  @override
  String get statusLegendTitle => 'Status Legend';

  @override
  String get databaseSection => 'Database';

  @override
  String get databasePath => 'Database path';

  @override
  String get openDatabaseDirectory => 'Open Directory';

  @override
  String get changeDatabase => 'Change Database';

  @override
  String get restartRequired => 'Restart Required';

  @override
  String get databaseChangedMessage =>
      'The database has been changed. The application will now close. Please reopen it to use the new database.';

  @override
  String get posNoun => 'noun';

  @override
  String get posVerb => 'verb';

  @override
  String get posAdjective => 'adjective';

  @override
  String get posAdverb => 'adverb';

  @override
  String get posPronoun => 'pronoun';

  @override
  String get posPreposition => 'preposition';

  @override
  String get posConjunction => 'conjunction';

  @override
  String get posInterjection => 'interjection';

  @override
  String get posArticle => 'article';

  @override
  String get posNumeral => 'numeral';

  @override
  String get posParticle => 'particle';

  @override
  String get posOther => 'other';

  @override
  String get partOfSpeech => 'Part of speech';

  @override
  String get baseForm => 'Base form';

  @override
  String get meaning => 'Meaning';

  @override
  String get addTranslation => 'Add translation';

  @override
  String get translations => 'Translations';

  @override
  String get review => 'Review';

  @override
  String get keyboardHintContinue => 'Space or Enter to continue';

  @override
  String get showAnswer => 'Show Answer';

  @override
  String get rateAgain => 'Again';

  @override
  String get rateHard => 'Hard';

  @override
  String get rateGood => 'Good';

  @override
  String get rateEasy => 'Easy';

  @override
  String get noCardsDue => 'No cards due for review';

  @override
  String get reviewComplete => 'Review Complete!';

  @override
  String reviewedCount(int count) {
    return 'Reviewed $count cards';
  }

  @override
  String reviewProgress(int current, int total) {
    return '$current of $total';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get ignore => 'Ignore';

  @override
  String get unignore => 'Unignore';

  @override
  String get markWellKnown => 'Mark as Well Known';

  @override
  String get flashcardReview => 'Flashcard Review';

  @override
  String get flashcardReviewDescription =>
      'Review due cards with spaced repetition';

  @override
  String get statisticsDescription =>
      'View vocabulary progress and status breakdown';

  @override
  String get cardsDue => 'Cards due';

  @override
  String get reviewedToday => 'Reviewed today';

  @override
  String get backupRestore => 'Backup & Restore';

  @override
  String get backupToGoogleDrive => 'Back up to Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restore from Google Drive';

  @override
  String get backupToICloud => 'Back up to iCloud';

  @override
  String get restoreFromICloud => 'Restore from iCloud';

  @override
  String lastBackup(String date) {
    return 'Last backup: $date';
  }

  @override
  String get noBackupYet => 'No backup found in iCloud';

  @override
  String lastBackupFromDevice(String date) {
    return 'From this device: $date';
  }

  @override
  String get neverBackedUpFromDevice => 'Never backed up from this device';

  @override
  String latestInICloud(String date) {
    return 'In iCloud: $date';
  }

  @override
  String lastRestore(String date) {
    return 'Last restored: $date';
  }

  @override
  String get noRestoreYet => 'Never restored on this device';

  @override
  String get backupSuccess => 'Backup completed successfully';

  @override
  String get restoreSuccess => 'Restore completed successfully.';

  @override
  String get restoreConfirmTitle => 'Restore Backup?';

  @override
  String get restoreConfirmMessage =>
      'This will replace all current data with the backup. This cannot be undone. Continue?';

  @override
  String get restore => 'Restore';

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String restoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get noBackupFound => 'No backup found';

  @override
  String get signInCancelled => 'Sign-in was cancelled';

  @override
  String get typingReview => 'Typing Review';

  @override
  String get typingSourceToTarget => 'Source → Target';

  @override
  String get typingTargetToSource => 'Target → Source';

  @override
  String get typingSourceToTargetDescription =>
      'Type the translation for each word';

  @override
  String get typingTargetToSourceDescription =>
      'Type the word for each translation';

  @override
  String get typeYourAnswer => 'Type your answer...';

  @override
  String get submit => 'Submit';

  @override
  String get correct => 'Correct!';

  @override
  String get incorrect => 'Incorrect';

  @override
  String correctAnswerWas(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get noTranslationsToReview => 'No cards with translations to review';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count day streak',
      one: '1 day streak',
    );
    return '$_temp0';
  }

  @override
  String activityPeriodSummary(int activeDays, int breakDays) {
    return '$activeDays days with $breakDays break days';
  }

  @override
  String get dailyActivityChart => 'Daily Activity (30 Days)';

  @override
  String get vocabularyGrowthChart => 'Vocabulary Growth';

  @override
  String get statusDistributionChart => 'Words by Status';

  @override
  String chartTooltipDate(String date) {
    return '$date';
  }

  @override
  String chartTooltipReviews(int count) {
    return 'Reviews: $count';
  }

  @override
  String chartTooltipWordsAdded(int count) {
    return 'Words Added: $count';
  }

  @override
  String chartTooltipTextsFinished(int count) {
    return 'Texts Finished: $count';
  }

  @override
  String get multipleChoiceReview => 'Multiple Choice';

  @override
  String get multipleChoiceSourceToTarget => 'Multiple Choice: Source → Target';

  @override
  String get multipleChoiceTargetToSource => 'Multiple Choice: Target → Source';

  @override
  String get multipleChoiceSourceToTargetDescription =>
      'Choose the correct translation for each word';

  @override
  String get multipleChoiceTargetToSourceDescription =>
      'Choose the correct word for each translation';

  @override
  String get multipleChoiceRomanization => 'Multiple Choice: Romanization';

  @override
  String get multipleChoiceRomanizationDescription =>
      'Choose the correct romanization for each word';

  @override
  String get writingPractice => 'Writing Practice';

  @override
  String get writingPracticeDescription =>
      'Practice writing characters from memory';

  @override
  String get statusHistoryChart => 'Vocabulary Progress';

  @override
  String get noActivityInRange => 'No data for this period';

  @override
  String get rangeWeek => '7d';

  @override
  String get rangeMonth => '1m';

  @override
  String get range3Months => '3m';

  @override
  String get range6Months => '6m';

  @override
  String get rangeYear => '1y';

  @override
  String get rangeCustom => 'Custom';

  @override
  String get radicalPractice => 'Radical Practice';

  @override
  String get radicalPracticeDescription =>
      'Write all 214 Kangxi radicals with stroke validation';

  @override
  String get radicalPracticeTitle => '214 Basic Radicals';

  @override
  String get allStrokes => 'All';

  @override
  String strokesN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n strokes',
      one: '1 stroke',
    );
    return '$_temp0';
  }

  @override
  String practicedNTimes(int n) {
    return 'Practiced $n×';
  }

  @override
  String radicalWritingTitle(String char) {
    return 'Writing: $char';
  }

  @override
  String get strokeDataLoadFailed =>
      'Couldn\'t load stroke data for this character.';

  @override
  String strokeProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String mistakesCount(int n) {
    return 'Mistakes: $n';
  }

  @override
  String get practiceComplete => 'Complete!';

  @override
  String get practiceAgain => 'Practice Again';

  @override
  String get clozeReview => 'Cloze Review';

  @override
  String get clozeEasyMode => 'Easy';

  @override
  String get clozeAdvancedMode => 'Advanced';

  @override
  String get clozeEasyDescription => 'Select the missing word from options';

  @override
  String get clozeAdvancedDescription => 'Type the missing word from memory';

  @override
  String get noSentencesToReview => 'No cards with sentences to review';

  @override
  String get noSentencesToReviewHint =>
      'Right-click a word in the reader and choose \"Mine sentence\" to add context sentences for cloze training.';

  @override
  String get mineSentence => 'Mine sentence';

  @override
  String get sentenceMined => 'Sentence saved for cloze training';

  @override
  String get sentenceAlreadyMined =>
      'This sentence is already saved for that word';

  @override
  String get noSentenceFound => 'No sentence found at this position';

  @override
  String get importFromLink => 'Import from link';

  @override
  String get importingEllipsis => 'Importing…';

  @override
  String get noFolderRoot => 'No folder (root)';

  @override
  String get selectCollection => 'Select collection';

  @override
  String fetchFailed(String error) {
    return 'Could not load page: $error';
  }

  @override
  String get openInReader => 'Open in reader after import';

  @override
  String get reviewTextWords => 'Review this text\'s words';

  @override
  String get scanningText => 'Scanning text…';

  @override
  String textReviewDue(int count) {
    return 'Due now ($count)';
  }

  @override
  String textReviewPracticeAll(int count) {
    return 'Practice all ($count)';
  }

  @override
  String get textReviewPracticeNote => 'Doesn\'t affect scheduling';

  @override
  String get textReviewNoWords => 'No vocabulary from this text yet';

  @override
  String get practiceModeBanner => 'Practice mode — results aren\'t saved';

  @override
  String rereadSuggestionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words you keep missing appear here',
      one: '$count word you keep missing appears here',
    );
    return '$_temp0';
  }

  @override
  String rereadSuggestionBody(String title) {
    return 'Reread “$title” to meet them in context.';
  }

  @override
  String get openText => 'Open text';

  @override
  String get rereadOtherTexts => 'Other texts';

  @override
  String get sentences => 'Sentences';

  @override
  String get addSentence => 'Add sentence';

  @override
  String get editSentence => 'Edit sentence';

  @override
  String get deleteSentenceConfirm => 'Delete this sentence?';

  @override
  String get noSentencesYet => 'No sentences yet';

  @override
  String get noSentencesYetHint =>
      'Add an example sentence to see this word in context.';

  @override
  String sentenceFromText(String title) {
    return 'From “$title”';
  }

  @override
  String get sentenceAddedManually => 'Added manually';

  @override
  String get useThisSentence => 'Use this sentence';

  @override
  String get sentenceCannotBeEmpty => 'Sentence cannot be empty';

  @override
  String get newTermSentencesHint =>
      'Sentences are saved together with the term.';

  @override
  String get discardChanges => 'Discard changes?';

  @override
  String get discardChangesBody =>
      'You have unsaved changes. Leave without saving?';

  @override
  String get languageTabGeneral => 'General';

  @override
  String get languageTabAdvanced => 'Advanced';

  @override
  String get wordPatternLabel => 'Word pattern (regex)';

  @override
  String get wordPatternHint =>
      'Matches one word. Leave empty for the default.';

  @override
  String get sentencePatternLabel => 'Sentence ending pattern (regex)';

  @override
  String get sentencePatternHint =>
      'Matches the punctuation that ends a sentence. Leave empty for the default.';

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String invalidRegex(String message) {
    return 'Invalid pattern: $message';
  }

  @override
  String get regexMatchesEmpty => 'The pattern must not match an empty string';

  @override
  String get wordPatternIgnoredForCharSplit =>
      'Ignored while \"Split by character\" is on.';

  @override
  String get advancedPatternsWarning =>
      'Changing these patterns affects how every text in this language is split. Word indexes rebuild automatically.';

  @override
  String get wordSegmentation => 'Word segmentation (Chinese)';

  @override
  String get wordSegmentationHint =>
      'Use jieba to split text into words instead of individual characters. Recommended for Mandarin Chinese.';
}
