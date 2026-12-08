# CLAUDE.md — LNT (Language Nerd Tools)

## Project overview

Flutter language learning app: import texts (URL, TXT, EPUB), track vocabulary with spaced repetition (FSRS), review via flashcards, translate with DeepL/LibreTranslate. Backup/restore via iCloud and Google Drive.

## Tech stack

- **Flutter** (stable channel), Dart SDK ^3.10.7
- **State management**: Provider + ChangeNotifier (`AppState` in `main.dart`, screen-level controllers in `lib/presentation/controllers/`)
- **Database**: SQLite via `sqflite` (+ `sqflite_common_ffi` for Linux/Windows)
- **DI / Service locator**: `get_it` — registered in `lib/service_locator.dart`
- **Architecture**: Lightweight Clean Architecture — `domain/` (pure Dart) → `data/` (SQLite/HTTP) → `application/` (use cases) → `services/` (business logic) → `presentation/` (controllers + screens + widgets). Dependency inversion via abstract interfaces in `domain/repositories/`.
- **Localization**: ARB files (`app_en.arb`, `app_uk.arb`) → `flutter gen-l10n`
- **Platforms**: iOS, macOS, Android, Linux, Windows, Web

## Project structure

```
lib/
├── main.dart              # Entry point, AppState provider
├── service_locator.dart   # get_it registrations + convenience getters
├── domain/                # Pure Dart — no Flutter, no I/O
│   ├── entities/          # Term, TextDocument, Language, ReviewCard, Collection, Dictionary, BookProgress, …
│   ├── value_objects/     # TermStatus, PartOfSpeech (immutable, equality-by-value)
│   ├── events/            # TermEvent (sealed class + subtypes)
│   ├── repositories/      # Abstract interfaces: TermRepository, TextRepository, … (12 interfaces)
│   └── hanzi_writer/      # Pure-Dart port of Hanzi Writer 3.5.0 (geometry, stroke matcher, quiz state, positioner)
├── data/                  # Concrete implementations — knows about SQLite, HTTP, files
│   ├── repositories/      # XRepositoryImpl classes (implement domain interfaces); BaseRepository
│   ├── datasources/       # DatabaseService (connection + migrations), database_migrations.dart
│   ├── services/          # DeepLService, LibreTranslateService, TtsService, ChineseSegmentationService, AiExplanationService
│   └── notifiers/         # DataChangeNotifier, DomainNotifier, EventStream
├── application/           # Use cases — named, injectable, testable operations
│   └── use_cases/
│       ├── review/        # ReviewTerm (FSRS scheduling + repo writes)
│       ├── terms/         # SaveTerm (term + translations + buffered TermSentenceEdits), BulkImportTerms
│       ├── texts/         # ResolveTextTerms (text → ReviewScope, incl. multi-word extras)
│       └── translation/   # TranslateTerm (DeepL/LibreTranslate selection)
├── services/              # Business logic: ReviewService, BackupService, ImportExportService, EpubImportService, UrlImportService, TextParserService, TextWordIndexService, DictionaryService, SettingsService, LoggerService, IsolateParser
├── presentation/          # All UI — thin screens, reusable widgets, controllers, theme
│   ├── controllers/       # ChangeNotifier controllers (one per screen or complex dialog)
│   │                      #   BaseController, LibraryController, VocabularyController,
│   │                      #   DashboardController, ReaderController, SettingsController,
│   │                      #   FlashcardReviewController, TermEditController, TextEditController,
│   │                      #   BaseTermSearchDialogController
│   ├── screens/           # Full-page UI screens (thin UI layer) — incl. term_edit_screen.dart
│   ├── widgets/           # UI components organized by screen
│   │   ├── term_edit/     # term_edit_screen.dart only (term_form_section, term_translation_list,
│   │   │                  #   term_sentences_view, term_history_view)
│   │   ├── shared/        # Used by 2+ screens (app_empty_state, highlighted_sentence, review_progress_*,
│   │   │                  #   animated_counter, translation_mixin, base_term_search_dialog,
│   │   │                  #   handwriting_canvas, review_options_grid,
│   │   │                  #   text_review_sheet, practice_mode_banner,
│   │   │                  #   review_session_app_bar, reread_suggestion_card, language_quick_picker, add_language_flow,
│   │   │                  #   stroke_quiz/ (StrokeQuizWidget + painter, animation, SVG path parser))
│   │   ├── dashboard/     # dashboard_tab.dart only (activity_heatmap, dashboard_charts,
│   │   │                  #   book_progress_card, cover_thumbnail)
│   │   ├── statistics/    # statistics_screen.dart only (status_history_chart)
│   │   ├── dictionaries/  # dictionaries_screen.dart only
│   │   ├── languages/     # language_edit_screen.dart tabs (language_general_tab, language_advanced_tab, language_presets)
│   │   ├── library/       # library_screen.dart only (dialogs + grid/list/search/status + book_cover)
│   │   ├── reader/        # reader_screen.dart only (dialogs, reader_content, paragraph_rich_text, …)
│   │   ├── review/        # review_screen.dart only (exercise_card, review_stats_section)
│   │   └── settings/      # settings_screen.dart only (section widgets)
│   ├── theme/             # AppTheme, AppColors extension, TermStatusUI, PartOfSpeechUI
│   └── models/            # chart_data.dart (view models for charts), review_session_spec.dart
├── utils/                 # Helpers, constants, CoverImageHelper, language_utils, radicals
└── l10n/                  # Localization (ARB files + generated)
```

### Key screens

- **home_screen.dart** — shell with 5 tabs via `HomeTab` enum: dashboard, texts (library), terms (vocabulary), review, languages
- **vocabulary_screen.dart** — browse and manage all terms
- **text_edit_screen.dart** — full-screen text editor (title, cover, content) replacing the old edit dialogs; pushed from the library and the reader, pops the updated `TextDocument` (callers write it)
- **language_edit_screen.dart** — full-screen language editor (General / Advanced tabs); the Advanced tab edits the word and sentence regexes, shown as their effective values
- **statistics_screen.dart** — learning analytics with status history charts
- **review_screen.dart** — entry point for review; links to exercise-specific screens:
  - **flashcard_review_screen.dart** — flip-card review
  - **multiple_choice_review_screen.dart** — multiple choice
  - **cloze_review_screen.dart** — fill-in-the-blank (`ClozeMode`: easy / advanced)
  - **typing_review_screen.dart** — typed answer (`TypingDirection`: sourceToTarget / targetToSource)
  - **stroke_review_screen.dart** — handwriting practice with canvas
- **radical_practice_screen.dart** / **radical_writing_screen.dart** — Kangxi radical learning (214 radicals)

## Common commands

```bash
flutter pub get              # Install dependencies
flutter analyze              # Run linter (must pass with no issues)
flutter gen-l10n             # Regenerate localization after editing .arb files
flutter build ipa            # Build iOS for TestFlight
flutter build macos          # Build macOS
```

## Key conventions

- **Service locator**: `setupServiceLocator()` in `main.dart` registers all services. Access via top-level getters: `db`, `settings`, `backupService`, `reviewService`, `deepLService`, `libreTranslateService`, `ttsService`, `chineseSegService`, `dataChanges`, `strokeData`. Use case getters: `reviewTerm`, `saveTerm`, `bulkImportTerms`, `translateTerm`, `resolveTextTerms`, `countClozeDue`, `createLanguage`.
- **Repository pattern**: `db.terms.getAll()` etc. `db` is a `DatabaseService` facade that exposes all repos typed to their domain interfaces. Each repo also registered individually: `sl<TermRepository>()`.
- Repositories use lazy `() => database` callback — DB can be closed and reopened. Concrete impls are `XRepositoryImpl` in `lib/data/repositories/`; domain interfaces are in `lib/domain/repositories/`.
- **Continuous collections ("books")** (v25, `collections.is_continuous`): a collection can be tracked as a book so reading progress is aggregated across its direct child texts, weighted by `LENGTH(content)` (not chapter count), with `finished` (`texts.status = 2`) as the only credit-bearing state. `CollectionRepository.getBookProgress(languageId, {limit, excludeCompleted})` returns `BookProgress` (`lib/domain/entities/book_progress.dart`) computed entirely in SQL; `getNextUnfinishedText(collectionId)` returns the first unfinished chapter in reading order, falling back to the first chapter when the book is fully read. EPUB import always sets `isContinuous: true` on the created collection; the collection dialog also exposes a manual "Track as book" toggle. The dashboard widget (`BookProgressCard`) shows the most recently read, non-complete books (count user-configurable, 3–15, default 5, via `settings.getBookProgressLimit()`/`dashboard_book_progress_limit`, set on the settings screen's `DashboardSettingsSection`) and opens the next unfinished chapter on tap; the library list/grid show a progress bar/percentage for every continuous collection, complete or not.
- **Dependency inversion**: `DatabaseService` accepts `SettingsService` and `DataChangeNotifier` via constructor — no `service_locator.dart` import inside `lib/data/`.
- **Reactive data layer**: `DataChangeNotifier` (`lib/data/notifiers/`) holds per-domain `DomainNotifier` instances (`dataChanges.terms`, `.texts`, `.languages`, `.collections`, `.reviewCards`, `.dictionaries`, `.termSentences`, `.radicalProgress`, `.translations`). Repositories call `notifyChange()` after mutations; screens/controllers `addListener` on relevant domains and auto-reload. Use `dataChanges.notifyAll()` for bulk invalidation (e.g. backup restore). `.settings` is a separate, non-DB channel that carries SharedPreferences changes affecting displayed data (e.g. the dashboard book-progress limit); fired explicitly by `SettingsController.saveSettings` only when a value actually changed, and deliberately excluded from `notifyAll()`.
- **Localization**: Always add strings to both `app_en.arb` and `app_uk.arb`, then run `flutter gen-l10n`. `MaterialApp`s (app and widget tests) take `appLocalizationsDelegates` / `appSupportedLocales` from `lib/l10n/app_localizations_setup.dart` — **not** the generated `AppLocalizations.localizationsDelegates`, whose gen-l10n template still uses the Material/Cupertino delegates deprecated in `flutter_localizations` (Flutter 3.50; replacements live in `material_ui` / `cupertino_ui`). `lib/l10n/generated/**` is excluded in `analysis_options.yaml` for that reason.
- **Language utilities** (`lib/utils/language_utils.dart`): `localizedLangName(l10n, isoCode)` returns a locale-aware display name; `langSortKey(s, locale)` returns a sort key that correctly orders Ukrainian special letters (Є, І, Ї, Ґ)
- **Translation provider lookups**: Use `DeepLService.deeplCode(isoCode)` and `LibreTranslateService.libreCode(isoCode)` (ISO 639-1, case-insensitive) — **not** name-based. `TranslationMixin` requires `String get languageCode` in addition to `languageName`
- **Target language**: stored via `settings.getDeepLTargetLang()` / `setDeepLTargetLang()` as uppercase DeepL code (e.g. `'EN'`, `'UK'`). Displayed and sorted via `TargetLanguageSection` on the settings screen (placed under app language, not inside the DeepL card)
- **Cover images**: stored as relative paths (`covers/<name>.jpg`) in documents dir, resolved at runtime by `CoverImageHelper`
- **Backup**: zip archive containing `lnt.db` + `covers/` directory
- **iCloud container**: `iCloud.lnt-db-backup`
- **Google Drive**: hidden app data folder (`appDataFolder`)
- **Google Sign-In v7**: singleton `GoogleSignIn.instance`, must call `initialize()` once before `authenticate()`

## UI and theming

- **Theme colors are the foundation**: Always use theme colors instead of hardcoded values for consistency across light/dark modes
- **AppColors extension** (`lib/presentation/theme/app_theme.dart`): Access via `context.appColors` for semantic colors:
  - `success` / `onSuccess` — Success states (green in light, lighter green in dark)
  - `warning` / `onWarning` — Warnings (orange in light, lighter orange in dark)
  - `streak` — Streak indicators
- **Material 3 ColorScheme**: Use `Theme.of(context).colorScheme` for standard roles:
  - `primary` / `onPrimary`, `secondary` / `onSecondary`, `tertiary` / `onTertiary`
  - `error` / `onError` — Error states
  - `surface` / `onSurface`, `background` / `onBackground`
- **SnackbarHelpers** (`lib/utils/snackbar_helpers.dart`): Use for consistent user feedback:
  - `showSuccess(context, message)` — Green background with theme-aware text
  - `showError(context, message)` — Red background with theme-aware text
  - `showWarning(context, message)` — Orange background with theme-aware text
  - `showInfo(context, message)` — Default theme colors
- **DialogHelpers** (`lib/utils/dialog_helpers.dart`): Use for consistent confirmation dialogs
- **AsyncHelpers** (`lib/utils/async_helpers.dart`): Use for async operations with error handling
- **Text overflow prevention**: Wrap text in `Expanded` widgets within `Row` layouts to prevent overflow with long translations (especially important for Ukrainian locale)

## Architecture notes

- `PlatformHelper.isApple` / `PlatformHelper.isDesktop` guards platform-specific features
- Database migrations in `lib/data/datasources/database_migrations.dart` with version numbering (current: **v27**)
- **`term_sentences` is the single source of truth for example sentences** (v26): `updated_at` added for LWW; v26 copies every legacy `terms.sentence` into a `term_sentences` row but leaves the column populated (a mixed-version device still reads it; clearing it would re-push the whole term table). `terms.sentence` is **deprecated** — retained for schema/payload compatibility, read by nothing after v26. Example sentences are edited on the term-edit screen's Sentences tab; edits are buffered in `TermEditController` and flushed by `SaveTerm` (which takes a `TermSentenceEdits` value object). Cloze eligibility, the flashcard/cloze sentence display, and CSV/Anki export all source sentences from `term_sentences`; CSV import routes its sentence column through `BulkImportTerms` into a `term_sentences` row. `TermSentenceEdits.added` carries `(text, sourceTextId?)` so a sentence seeded from the reader keeps its provenance through `SaveTerm`; the reader's "Mine sentence" (`ReaderController.mineSentenceForTerm`) guards duplicates via `TermSentenceRepository.existsForTerm` (case/whitespace-insensitive). `getCountsByTermIds` (chunked by 500) feeds the reader word tooltip's "N examples" line; `ReaderController.sentenceCounts` (and `ForeignTermInfo.sentenceCount`) is kept fresh explicitly (`handleTermSaved`, `mineSentenceForTerm`, full reload) rather than via a `dataChanges` listener.
- **`terms.ipa`** (v27) holds an AI-generated IPA transcription, distinct from `romanization` (pinyin/romaji, feeds `MultipleChoiceDirection.romanization`). Populated on demand from the term-edit screen's IPA field (`AiExplanationService.transcribeIpa` + `normalizeIpa`, called via `TermEditController.fetchIpa`); the CTA always overwrites the field silently, no confirmation. It can also be fetched automatically on screen open when `ai_auto_fetch_ipa` is on (`TermEditController.fetchIpa(onlyIfEmpty: true)`), which drops the result instead of overwriting if the user typed into the field while the request was in flight; the manual CTA is unaffected and still overwrites. Rides the existing `term` sync payload with no collector/applier change (same as `collections.is_continuous` in v25) — known trade-off: a device still on ≤ v26 that pulls a term event carrying `ipa` throws `no such column: ipa` on that event, which the pull loop's per-event catch skips (it recovers once that device upgrades). Displayed on the flashcard front/back, the reader's word tooltip (`widgets/reader/word_tooltip.dart`), the reader's foreign-word and translation dialogs, and included in CSV export/import (6th column) and Anki export (back, after romanization).
- **Sentence boundaries** come from `TextParserService.sentenceRanges(text, language)` — half-open `[start,end)` offsets into the original text, shared by `splitIntoSentences` and `getSentenceAtPosition` so the two can't disagree. Delimiters are kept, trailing closing quotes are absorbed onto the sentence they end, a blank line is an unconditional boundary, and a delimiter directly followed by a lowercase word (ellipsis, `"stop!" she said`) is treated as mid-sentence. Abbreviations/decimals/initials are protected length-preservingly. `characterSubstitutions` pairs that change length are dropped at parse time so offsets stay aligned with raw content.
- **Term occurrence** matching for cloze blanks and `HighlightedSentence` goes through `TextParserService.findOccurrence(sentence, termLowerText, language:)` — word-boundary aligned, never `indexOf` (so `on` can't match inside `London`); returns `null` when the term does not literally occur, and the cloze screen then drops that card. `findAllOccurrences` (same rules, every non-overlapping match) backs `HighlightedSentence`, which bolds all occurrences; callers should pass the term's `Language` so character-split and custom word regexes apply.
- **`TextParsingDefaults`** (`lib/domain/value_objects/`) is the single source of truth for the tokenizer/splitter/abbreviation defaults. **There is no migration** rewriting stored `regexp_word_characters` / `regexp_split_sentences`: `legacyWordPatterns` / `legacySentencePatterns` list the historical values, which `TextParserService` reads as "unconfigured" and replaces with the current default. **Never remove an entry from those sets** — rows in the wild still hold them. `effectiveWordPattern` / `effectiveSentencePattern` resolve a stored value to what the parser uses; the parser and the language editor UI both go through them.
- **Foreign keys are enforced**: `PRAGMA foreign_keys = ON` is set in `openDatabase(onOpen:)` — deliberately *not* `onConfigure`, because sqflite wraps `onCreate`/`onUpgrade` in a transaction where the pragma is a silent no-op, and the drop/recreate migrations (v18, v20) must run unenforced. Consequences: `ON DELETE CASCADE`/`SET NULL` now actually fire, and any new code must insert parents before children. v22 cleans pre-existing orphans first — mandatory, since SQLite validates child key columns on UPDATE, so a dangling reference makes its row permanently un-updatable.
- **Stale `new_*` foreign keys** (repaired in v24, `repairStaleRenameForeignKeys`): the v18 UUID migration and v20's cover-image rebuild both did `CREATE TABLE new_x` → copy → `DROP TABLE x` → `ALTER TABLE new_x RENAME TO x`. SQLite only rewrites `REFERENCES` clauses in *other* tables during a rename when FK enforcement is on, and it is deliberately off during migrations — so every child kept `REFERENCES new_terms`, naming a table that no longer existed. Inert until v22 enabled `PRAGMA foreign_keys = ON`, after which **every insert/update on an affected table failed** with `no such table: main.new_terms` (reviewing was completely broken). v24 rebuilds each affected table from its own DDL with the reference corrected; rows are untouched. **When adding a rebuild-style migration, never rely on `ALTER TABLE ... RENAME` to fix up other tables' foreign keys** — write the child tables' DDL with the final name, or repair afterwards. The repair avoids `ALTER TABLE ... RENAME` itself, since outside legacy mode it re-resolves the whole schema and would fail on the very dangling names it is fixing.
- **Text ↔ word index** (v23, `text_words` + `text_word_index`): a **local, derived cache** — never synced, never tombstoned, rebuildable from `texts.content`, and carried inside the backup zip without special-casing. `text_words(text_id, lower_text, occurrences, first_position)` is keyed on the *normalized word form*, not term id, so it survives term CRUD untouched; the term↔text relation is derived at query time by joining `text_words.lower_text = terms.lower_text AND terms.language_id = texts.language_id`. `text_word_index(text_id, content_hash, …)` records what was indexed so a rebuild only happens when the content actually changes. Both cascade on text delete. **Multi-word terms are not in the index** (the tokenization is deliberately term-independent) — they are resolved separately by `ResolveTextTerms`. Invalidated by `TextRepositoryImpl.update` and by the `text` branch of `SyncPullService.applyEvent`; populated lazily by `TextWordIndexService.ensureIndexed`, which `ReaderController` fires and forgets after parsing so any text the user reads is already warm.
- **TextWordIndexService** (`textWordIndex`): builds the index. Tokenizes via `compute(parseInIsolate, …)` with an **empty** `termsMapData` (that is what keeps it term-independent); jieba languages (`splitByCharacter && useWordSegmentation`) run on the main isolate instead, since jieba needs `rootBundle`. Staleness is detected with a sha1 `indexHash` (content + tokenizer config: split-by-character, segmentation, substitutions, effective word pattern), not a timestamp, so editing a language's word regex rebuilds its texts' indexes lazily.
- EPUB parsing via `epub_pro` package (camelCase API)
- **Reader word popup** (`widgets/reader/reader_word_popup.dart`): tapping a word opens `ReaderTranslationDialog` / `ReaderForeignWordDialog` through `showReaderWordPopup`, a transparent-barrier `showGeneralDialog` positioned by `ReaderWordPopupLayoutDelegate`. `ParagraphRichText.onWordTap` passes the word's global `Rect`; the popup sits **below** the word if it fits, else above, else on the side with more room, centered on the word and clamped to the safe area. The word-list drawer has no on-screen word, so it passes a `null` anchor and the popup is centered. Popups use `ReaderWordPopupCard` (not `Dialog`, whose `Align` defeats the layout delegate) and show an "N examples" line (`WordExampleCountLine`) when the count is > 0. Terms without translations skip the popup and go straight to `TermEditScreen`. Known limitation: resizing a desktop window with the popup open may leave it off the word.
- **Library drag-to-move** (`widgets/library/library_draggable.dart`, `LibraryDraggable`): library grid/list items use it instead of a plain `Draggable`, which would steal vertical swipes from scrolling. Touch/stylus drags start with a long-press (`DelayedMultiDragGestureRecognizer`, haptic tick); mouse/trackpad drags start immediately; hold-then-release without moving (touch, grid only) or long-press/right-click (mouse) opens the options sheet via `onShowOptions`. List-row title `Tooltip`s use `TooltipTriggerMode.manual` so their touch long-press does not beat the drag. `BookCover` no longer has `onLongPress`.
- **Reader font size** is persisted (`settings.getReaderFontSize()`, key `reader_font_size`, 12–32, default 18). `ReaderController` loads it once on open and persists it when the font-size dialog closes; `TextEditScreen` renders its content field with the same size, the shared reader line height (`ReaderScreenConstants.lineHeight`), and the language's text direction. The term-edit Sentences tab has its own persisted size (`settings.getTermSentencesFontSize()`, key `term_sentences_font_size`, 12–32, default 16, step 2), loaded and changed through `TermEditController.sentenceFontSize` / `changeSentenceFontSize`.
- **Home screen selection**: `HomeScreen` follows `AppState.selectedLanguageId` changes (`_onAppStateChanged`) in addition to `dataChanges.languages`, so a language created elsewhere becomes selected. First-run empty state is an inline `LanguageQuickPicker`; the Languages screen `+` opens it as a bottom sheet. The "Add dictionaries?" prompt is skipped for the first language.
- **Screen controllers** (`lib/presentation/controllers/`): `SettingsController`, `LibraryController`, `VocabularyController`, `DashboardController`, `ReaderController`, `FlashcardReviewController`, `TermEditController` (drives `term_edit_screen.dart`), `TextEditController` (drives `text_edit_screen.dart`), `TextEditController` (drives `text_edit_screen.dart`), plus `BaseTermSearchDialogController` for a complex dialog. Each extends `BaseController` (which extends `ChangeNotifier`), provided via `ChangeNotifierProvider`. Controllers own all state and db access; screens/widgets are thin UI layers. `BaseController.safeNotify()` prevents post-dispose notification errors. Controllers never hold `BuildContext` — dialog-showing and SnackBars stay in the widget layer.
- **SettingsController backup state**: tracks `icloudRemoteDate` (date of file in iCloud), `icloudLocalDate` (last backup from this device), `lastRestoreDate`, `isCheckingBackup`. Call `recheckICloudBackup()` to refresh the remote date.
- **Use cases** (`lib/application/use_cases/`): `CreateLanguage` (language row + its default Google Translate dictionary; shared by the home quick picker and Languages screen via `widgets/shared/add_language_flow.dart`), `ReviewTerm` (owns FSRS scheduler, writes review log + card + term status), `SaveTerm` (create/update term + replaceForTerm in one call), `BulkImportTerms`, `TranslateTerm` (provider selection + language-code mapping), `CountClozeDue` (due cards whose stored sentence yields a word-boundary `findOccurrence` — the honest cloze badge count; the old `getClozeDueCount` SQL `EXISTS` over-reported). `ReviewService` delegates to `ReviewTerm` and is injected via constructor. Use case getters in `service_locator.dart`: `reviewTerm`, `saveTerm`, `bulkImportTerms`, `translateTerm`, `resolveTextTerms`, `countClozeDue`, `createLanguage`.
- **FSRS / spaced repetition**:
  - `ReviewTerm` holds a rebuildable `fsrs.Scheduler`. Desired retention is user-configurable (`settings.getDesiredRetention()`, default 0.9, clamped 0.80–0.97); `ReviewService.initialize()` (called once at startup in `main.dart`) loads it and calls `ReviewTerm.configure(...)`. `SettingsController.saveSettings()` re-applies it via `reviewService.configure(...)`. Learning steps `[1m, 10m]`, relearning `[10m]`, max interval 36500, fuzzing on.
  - **Rating mapping**: flashcard/stroke modes let the user pick all four ratings. Auto-graded modes (multiple choice, typing, cloze) map **correct → `good`, wrong → `again`** (a wrong answer must lapse the card into relearning — never `hard`, which would keep growing the interval).
  - **Term status** is derived from FSRS card state after each review (`ReviewTerm.mapFsrsToTermStatus`): learning/relearning → unknown/learning2; review state bucketed by stability (<7 learning3, <30 learning4, <90 known, ≥90 wellKnown). "Well known" terms **stay scheduled** — they keep their review card and resurface when FSRS says they're due (only `ignored` terms have cards deleted / are excluded from due queries).
  - **Daily new-card limit** (`settings.getNewCardsPerDay()`, default 20, max 50, `0` = unlimited): enforced inside `ReviewCardRepositoryImpl` (which takes an optional `SettingsService`), so `getDueCards`/`getDueCount`/`getClozeDueCandidates` consistently cap "new" cards (those with no `review_logs` row) while never capping review cards. Budget = `perDay − terms first reviewed today`.
  - **Session card limit** (`settings.getSessionCardLimit()`, default 50, range 10–200 step 10, `0` = unlimited): the maximum number of cards one review session serves. Enforced inside `ReviewCardRepositoryImpl.getDueCards` (via `_resolveLimits`), so all six exercise screens — graded, practice and text-scoped alike — inherit it with no call-site changes; an explicit `limit:` argument still overrides it, and a repo built without a `SettingsService` keeps the historical `AppConstants.dueCardLimit` hard cap. The SQL fetch deliberately takes `2 ×` the limit and trims **after** the daily new-card budget filter, since that filter drops rows in Dart *after* the SQL `LIMIT` and would otherwise shrink the session below the configured size (unlimited fetches with SQLite's negative-`LIMIT` = no-limit). `getDueCount` is **not** capped — badges and "Due now (N)" keep reporting the true backlog. `getClozeDueCandidates` also skips the session limit deliberately: the cloze screen must first drop the cards whose sentence has no usable occurrence, then trim to the session size itself.
  - **Status filter**: `getDueCards`/`getDueCount`/`getClozeDueCandidates` take an optional `List<int>? statuses` that appends `AND t.status IN (…)` (composes with the `ignored` guard + new-card budget). The review screen (`widgets/review/review_status_filter_chips.dart`, `ReviewStatusGroup` enum grouping Unknown / Learning / Known / Well-known) holds a multi-select chip set and threads a flattened `statusFilter` into every exercise screen + the displayed due counts; all-or-none selected → `null` (no filter).
  - **Stats** (statistics screen): `reviewLogs.getRetention(languageId, {days=30})` returns `(total, recalled)` where recalled = ratings better than `again`; `reviewCards.getDueForecast(languageId, {days})` returns per-day due counts (overdue folded into today). Rendered by `widgets/statistics/due_forecast_chart.dart` + an inline retention card.
  - **Per-word history**: `reviewLogs.getByTermId(termId)` → `List<({DateTime reviewedAt, int rating, int? durationMs})>` and `termStatusLog.getByTermId(termId)` → `List<({DateTime changedAt, int status})>` (both oldest-first). `TermEditScreen` (`screens/term_edit_screen.dart`, pushed as a `MaterialPageRoute` on every platform) is a three-tab screen (Edit / Sentences / History via `DefaultTabController`); the History tab (`widgets/term_edit/term_history_view.dart`) shows a summary, a status-journey `fl_chart`, the status timeline (consecutive identical statuses collapsed in `TermEditController`), and the review log. A status row is written on *every* review, so collapse to transitions before display.
  - **Session scoping** (`ReviewScope`, `lib/domain/value_objects/review_scope.dart`): one value object replacing the old `List<int>? statuses` parameter on `getDueCards` / `getDueCount` / `getClozeDueCandidates`. Carries `statuses`, `textId`, `extraTermIds` and `includeNotDue`. Text filtering compiles to a correlated `EXISTS` against `text_words` — **not** an `IN (…)` list, since a chapter easily exceeds SQLite's 999 host-parameter limit; `extraTermIds` (multi-word terms, capped at 400) is OR-ed alongside it. `includeNotDue` drops the `next_due <= ?` predicate **and** bypasses the daily new-card budget.
  - **`ReviewSessionSpec`** (`lib/presentation/models/`) is what the six exercise screens take instead of `language` + `statusFilter`: `language`, `scope`, `graded`, `sourceTextId`/`sourceTextTitle`. `graded: false` is a **practice pass** — ratings advance the deck but write nothing (no review log, no card update, no status log, no FSRS change), routed through `ReviewService.practiceTerm`. Never mix graded and ungraded cards in one session: grading a not-yet-due card shrinks elapsed-days and depresses FSRS stability gain. Practice sessions always show `PracticeModeBanner` (via `reviewSessionAppBar`) and skip the `dataChanges` notify on dispose.
  - **Returning from a session**: term statuses moved, so the screen underneath is stale. Both entry points refresh explicitly on return — `ReaderController.refreshTermStatuses()` (re-reads the term map, rebinds tokens and legend counts, **no re-parse**) and `LibraryController.recalculateUnknownCountForText`. Deliberately *not* `dataChanges.terms` listeners: the review repositories notify on every single rating, which would re-run this dozens of times per session while the screen is not even visible. Note `_rebindWordTokens` compares term **status** as well as id — after a review the id is unchanged and only the status moved.
  - **Text-scoped review**: `ResolveTextTerms` (`resolveTextTerms`) turns a `TextDocument` into a `ReviewScope` — `ensureIndexed` for single-word forms, plus a multi-word scan of the content (the reader passes its already-bound terms via `knownMultiWordTerms` to skip it). Entry points: an `Icons.school` action + overflow item in `ReaderAppBar`, and menu entries in the library list/grid. All route through `showTextReviewSheet` (`widgets/shared/text_review_sheet.dart`), which offers **Due now (N)** (graded) or **Practice all (M)** (ungraded) and then an exercise picker.
  - **Reread suggestion**: `ReviewSessionOutcome` (`controllers/review_session_outcome.dart`) collects `Rating.again` term ids during a session — in practice mode too, since a failure is still signal. `RereadSuggestionCard` (`widgets/shared/`) renders on the completion screen (as `ReviewCompletionState.footer`): it ranks failures by `reviewLogs.getLapseCounts` (≥2 lapses in 90 days, falling back to all failures), caps at 20, and asks `textWords.textsContainingTerms` for texts holding ≥2 of them, read-before-unread. Renders `SizedBox.shrink()` when there is no candidate. Multi-word terms are out of scope for this reverse lookup.
  - Review settings UI: `widgets/settings/review_settings_section.dart` (retention + new-cards-per-day + cards-per-session sliders), driven by `SettingsController` (`desiredRetention`, `newCardsPerDay`, `sessionCardLimit`). SharedPreferences keys: `desired_retention`, `new_cards_per_day`, `session_card_limit`. The cards-per-session slider snaps its `1–9` gap up to 10 (`0` is unlimited); saving it fires no `dataChanges` notification since nothing on screen renders from it.
  - Dictionary settings UI: `widgets/settings/dictionary_settings_section.dart` (two switches), driven by `SettingsController` (`dictionaryDarkenPages`, `dictionaryCoverNavigation`); saving fires no `dataChanges` notification since the values are read each time a dictionary opens.
  - Dashboard settings UI: `widgets/settings/dashboard_settings_section.dart` (Reading progress item-count slider, 3–15, default 5), driven by `SettingsController` (`bookProgressLimit`). SharedPreferences key: `dashboard_book_progress_limit`. Saving fires `dataChanges.settings.notify()` only when the value changed, since `DashboardController.loadData()` is expensive.
- **System Dictionary** (iOS, iPadOS, macOS only): a virtual `Dictionary` (`Dictionary.system(languageId)`, `isSystem` ⇔ `url == Dictionary.systemUrl`) that `DictionaryService.getActiveDictionaries` prepends in memory — it is **never stored** (no migration, sync or backup involvement). Opening it goes through `openDictionaryLookup`, which branches first on `isSystem` and calls `SystemDictionaryService.lookUp` (`lib/data/services/`), a `lnt/system_dictionary` method channel (`lookUp(String)`): iOS presents `UIReferenceLibraryViewController` (`AppDelegate.swift`, form sheet on iPad), macOS shows the native Look Up popover via `NSView.showDefinition(for:at:)` (`MainFlutterWindow.swift`). Public APIs only — no private DictionaryServices symbols. Failures (`PlatformException`/`MissingPluginException`) surface as a `systemDictionaryFailed` SnackBar. Enabled per language via SharedPreferences `system_dictionary_enabled_<languageId>` (`settings.getSystemDictionaryEnabled`, missing = on; not backed up or synced), edited by a switch on the language edit screen's General tab shown only for an existing language on Apple and written on Save. Platform detection is `SystemDictionaryService.isSupported` (`!kIsWeb` + `defaultTargetPlatform`, **not** `PlatformHelper`, so tests can override it). UI shows `dictionaryDisplayName(l10n, dict)` for the localized name. The dictionaries management screen and the languages screen's "Add dictionaries?" check read `db.dictionaries` directly so they never see the entry; `DictionaryService` takes optional injected `dictionaries`/`settingsService`, resolved lazily. Flashcard and stroke review screens now use `getActiveDictionaries` (hiding inactive dictionaries). `VocabularyController` loads its list once, so toggling the switch applies on its next `loadDictionaries()`.
- **Dictionary WebView theming** (`dictionary_webview_screen.dart`): a theme-coloured `_LoadingCover` overlay always hides the first load (no setting); `setBackgroundColor(surface)` is applied on iOS/Android only and skipped on macOS (`setOpaque` isn't implemented there — the cover handles it). Two global, unsynced, un-backed-up SharedPreferences switches (missing = `false`), edited in `widgets/settings/dictionary_settings_section.dart`: `dictionary_cover_navigation` (also re-cover on link taps/back/forward/reload) and `dictionary_darken_pages` (inject `buildDarkenCss(surface)` from `lib/utils/dictionary_page_style.dart` when the effective theme brightness is dark). `openDictionaryLookup` reads both **before** `Navigator.push` and passes them as `darkenPages` / `coverOnNavigation` constructor params, so the screen never touches the service locator. Darkening is skipped when the dictionary has non-empty `customCss` (it would double-invert a dark custom theme). Style injection runs in `onPageFinished` inside try/finally so a JS failure can't leave the page covered; an ~8 s `_revealTimer` started in `onPageStarted` reveals regardless, and only main-frame `onWebResourceError`s reveal.
- **TtsService** (`ttsService`): text-to-speech via `flutter_tts`; access via `ttsService` getter.
- **ChineseSegmentationService** (`chineseSegService`): word tokenization via `jieba_flutter` for Chinese texts.
- **AiExplanationService**: AI-powered word/phrase explanations; supports OpenAI, Anthropic, and Ollama backends. Not registered as a singleton — instantiated where needed. Settings managed via `ai_settings_section.dart`, including the two auto-fill switches `ai_auto_fetch_ipa` / `ai_auto_translate` (`SettingsService`, both default off — a missing key means `false`, no migration needed). `TermEditController` takes an optional injected `AiExplanationService? aiService` (mirrors `ReaderController`, so tests can fake it) and exposes `Future<void> ready` (the captured `_initialize()` future) plus a one-shot `claimAutoFill()` that returns which of IPA/translation auto-requests to run based on the settings, `hasAi`, non-empty term text, and whether the field is already filled — `false` for both on any call after the first. `TermEditScreen.initState` awaits `ready` then calls `claimAutoFill()` and fires the two requests in parallel through the existing manual handlers (which already show the `aiIpaFailed` / `aiTranslateFailed` SnackBars on failure); nothing runs if AI isn't configured.
- **Radicals** (`lib/utils/radicals.dart`): `Radical` class + `kRadicals` constant with all 214 Kangxi radicals. Progress tracked via `RadicalProgressRepositoryImpl` and `dataChanges.radicalProgress`. Writing practice (`RadicalWritingScreen`) uses `StrokeQuizWidget` (`widgets/shared/stroke_quiz/`): pure Flutter (CustomPainter + a raw `Listener`, no WebView), so it works offline on all six platforms. Input is a `Listener`, not a pan recognizer, so strokes shorter than the touch slop are still graded as in Hanzi Writer (a tap is a single-point stroke and is ignored); one pointer draws at a time, mouse only with the primary button. It emits `StrokeQuizLoaded(totalStrokes)` once data is ready (the screen shows its progress bar from that), and a changed `character` restarts the quiz via `didUpdateWidget` (a new key still works). `RadicalWritingScreen` waits `StrokeQuizAnimation.completionFlashDuration` (400 ms) after `StrokeQuizComplete` before opening its dialog so the flash is visible; `recordCompletion` still runs immediately. Grading is `lib/domain/hanzi_writer/`, a one-to-one port of Hanzi Writer 3.5.0's TypeScript (MIT); **the matcher must stay in exact parity with `test/domain/hanzi_writer/stroke_matcher_golden_test.dart`** (14,378 cases produced by the original `strokeMatches`) — never tune a threshold to pass a case. Stroke data comes from `assets/hanzi/radicals.json` (hanzi-writer-data 2.0.1, Arphic PL) through `StrokeDataService` (`strokeData` getter): asset first, jsDelivr CDN fallback for non-radicals, memory cache only, no `dart:io`. The widget's animation clock is a `Stopwatch` (the `Ticker` only drives repaints, since `Ticker.elapsed` resets on restart); tests inject a fake-time `clock`. Licences are registered with `LicenseRegistry` in `main.dart`. Regenerate the asset or the golden fixture with the Node scripts in `tool/hanzi_writer/` (see its README).

## Sync layer

Sync with `lnt-server` (sibling project at `../lnt-server`) is split across four services in `lib/services/`:

| File | Responsibility |
|---|---|
| `sync_service.dart` | Orchestrator: `sync()` / `fullSync()`; creates API clients; drives pull → push pipeline |
| `sync_image_service.dart` | Image upload (push) and download/register (pull); `prefetchImageRefs`, `syncCoverImages`, `resolveCoverImageId` |
| `sync_push_service.dart` | Collects local DB rows into `EventInput` batches: `collect{Languages,Collections,Texts,Terms,TermSentences,ReviewCards,ReviewLogs,StatusLogs}` — `collectTermSentences` runs right after `collectTerms` so a parent term precedes its sentences in the batch |
| `sync_pull_service.dart` | Applies remote events to local DB: `applyEvent`, `validatePayload` |

`text_words` / `text_word_index` are local derived caches and are deliberately outside sync — not collected, not applied, not tombstoned. The only sync-side interaction is one `text_word_index` invalidation after the `text` upsert in `applyEvent`.

### SyncApi (`lib/data/services/sync_api.dart`)

- `SyncApi(baseUrl)` — unauthenticated; use **only** for `resolveUser()`.
- `SyncApi.withToken(baseUrl, token)` — authenticated; adds `Authorization: Bearer <token>` to all requests.

`resolveUser()` returns `(String userId, String token)`. The token is persisted in `SettingsService` under `sync_token` and passed to `SyncApi.withToken` on every subsequent sync. Clearing the token (via `clearSyncState()` or changing nickname) forces a fresh resolve.

All calls except `pushEvents` retry up to 3× on transient network errors with exponential backoff. `pushEvents` has a timeout but **no retry** — retrying a push would duplicate events server-side.

### Pull phase (pagination-aware)

1. Loop `api.pullEvents(userId, since: cursor, limit: 1000)` until `events` is empty.
2. Before applying each page: `imageService.prefetchImageRefs` downloads all referenced cover images in parallel (concurrency 4) into `imageRefCache`.
3. Apply each event via `pullService.applyEvent`; catch exceptions per-event so one bad event doesn't abort the whole pull.
4. Advance cursor to `events.last.seq`; persist `latestSeq` when done.

`applyEvent` resolves the LWW domains (`language/collection/text/term/term_sentence/review_card`, mapped to tables in `SyncPullService._lwwTables`) by comparing timestamps, and uses `ConflictAlgorithm.ignore` for append-only logs (`review_log/term_status_log`, which bypass LWW entirely). The `term_sentence` case skips-and-logs when the parent term is missing locally rather than throwing on the FK. The `term` domain wraps delete-old-translations + insert-new-translations in a **sqflite transaction** to prevent partial writes leaving a term with no translations.

### Last-write-wins and tombstones

- **Event timestamp** = `payload['updated_at']` → `payload['created_at']` → `event.clientTs`. **Local row timestamp** = `updated_at` → `created_at`. A remote write is applied only when strictly newer; equal timestamps are a no-op (the device's own push echoing back).
- Writes go through `_upsert` (UPDATE, then INSERT if no row matched) — **never `ConflictAlgorithm.replace` on LWW parent tables**. With FKs enforced, SQLite REPLACE deletes the existing row first and cascades its children away. Rows inside `translations` may still use `replace`; they are rewritten wholesale inside the term transaction.
- **Deletions** are `{'_deleted': true, 'deleted_at': …}` payloads under the entity's own domain/`entity_id`. Local table `sync_tombstones(domain, entity_id, deleted_at)` records both locally-initiated and remotely-applied deletes. Every user-initiated delete in a repository calls `BaseRepository.recordTombstone(db, domain, id)` when `result > 0`; `collectTombstones` pushes them.
- A write **newer** than a tombstone resurrects the entity and clears the tombstone; a delete **older than or equal to** the local row's timestamp loses and records nothing. Children removed by FK cascade get **no tombstones of their own** — the parent's tombstone triggers the same cascade elsewhere.
- Every mutation of a synced table must set `updated_at` (`terms`, `collections`, `languages`, `texts`, `review_cards`, `term_sentences`), otherwise the edit is invisible to push and loses every LWW comparison. `TermSentenceRepositoryImpl.create`/`update` stamp it; `delete` records a `term_sentence` tombstone (children cascaded by a term delete do **not** get their own).
- **`collections.is_continuous`** rides the existing `collection` domain payload with no collector/applier changes: `collectCollections` builds the payload from the whole row, and `applyEvent`'s `collection` branch upserts whatever keys the payload carries. A payload omitting the key (older client) leaves the local value untouched on UPDATE and defaults to `0` on INSERT.

### Push phase

1. `imageService.syncCoverImages`: SHA-256-hash unsynced cover images, batch-check server, upload missing in parallel (concurrency 4), persist `sync_hash`.
2. `pushService.collect*`: query local tables filtered by `lastPushedAt`. Content collectors filter on `COALESCE(updated_at, created_at) > since` and stamp `clientTs` from the row's own timestamp; `collectLanguages` is incremental too (`updated_at > since`). `collectTermSentences` **must** be called immediately after `collectTerms` (before `collectReviewCards`) so within a batch the parent term precedes its sentences — pull applies events in order and a sentence ahead of its term fails the FK.
3. `pushService.collectTombstones` (runs last): emits `_deleted` events for `sync_tombstones` rows newer than `since`.
4. Push in batches of 200 via `api.pushEvents`.

### Settings keys (SharedPreferences)

| Key | Purpose |
|---|---|
| `sync_server_url` | Base URL of lnt-server |
| `sync_nickname` | User's nickname |
| `sync_user_id` | UUID from server (cached after first resolve) |
| `sync_token` | Bearer token (cached after first resolve; cleared with sync state) |
| `sync_device_id` | Stable per-install UUID |
| `sync_last_pulled_seq` | Server seq cursor for next pull |
| `sync_last_pushed_at` | Milliseconds epoch; used to filter push queries |

### Error UX (`sync_settings_section.dart`)

`_syncErrorMessage(e)` maps to user-readable strings:
- `SyncApiException` → `"Server error (N): …"` (shows HTTP status)
- `SocketException` / `TimeoutException` → `"Network error — check your connection and server URL"`
- Everything else → `"Sync failed: $e"`

## Testing

- **Command**: `flutter test` — runs all ~513 tests in about a minute
- **Expected output**: `All tests passed!` with no failures or errors
- **Verification**: Use exit code pattern to avoid parsing verbose output:
  ```bash
  flutter test > /dev/null 2>&1 && echo "✅ All tests passed!" || echo "❌ Some tests failed"
  ```
- **Test coverage**:
  - `test/application/` — Use cases: ReviewTerm (FSRS + repo writes, rating semantics, retention `configure()`), SaveTerm, BulkImportTerms, TranslateTerm, ResolveTextTerms (multi-word detection per language config, 400-term cap, reader fast path), CountClozeDue (`count_cloze_due_test.dart` — excludes a term whose only sentence has no boundary occurrence, counts a two-sentence term once); SaveTerm also covers `TermSentenceEdits` (buckets applied against the resolved id, `.empty` writes nothing, `sourceTextId` persisted)
  - `test/application/create_language_test.dart` (language-then-dictionary order, dictionary name/URL, no dictionary on insert failure); `test/widgets/language_quick_picker_test.dart` (popular chips, existing-code hiding, search, double-tap guard, custom link, `LangPreset.toLanguage`)
  - `test/services/` — Pure-logic services (text parser, review service, import/export, EPUB import, backup archive format, data change notifier, Chinese segmentation, text word index service)
  - `test/repositories/` — BaseRepository pattern (reactive notifications, LIKE escaping); `review_card_repository_test.dart` (term-event card lifecycle, due-card status filtering, status-filter queries, `ReviewScope` text/extraTermIds/includeNotDue scoping, due forecast, daily new-card limit, `getClozeDueCandidates` (sentence-gated, scope-aware, budget-aware, not session-capped) — in-memory DB); `review_log_repository_test.dart` (retention aggregation, per-term history, `getLapseCounts` windowing + chunking); `term_status_log_repository_test.dart` (per-term status history); `term_sentence_repository_test.dart` (create/update/delete round-trip, `updated_at` stamping, tombstone on delete, `getByTermIds` grouping, `existsForTerm` case/whitespace-insensitivity + term scoping); `text_word_repository_test.dart` (index replace/invalidate, same-language term matching, text ranking); `collection_repository_test.dart` (`isContinuous` persistence, `getBookProgress` length-weighting/exclusion/ordering/language-scoping, `getNextUnfinishedText` ordering and fallback)
  - `test/controllers/` — Screen controllers (LibraryController listener lifecycle and CRUD delegation); `flashcard_review_controller_test.dart` drives a text-scoped session end to end against a real DB (graded + practice, completion screen, and the guarantee that a failed write never strands the phase on `rating`); `reader_controller_test.dart` (`refreshTermStatuses` repaints changed statuses and legend counts without re-parsing); `term_edit_controller_test.dart` (`visibleSentences` merges persisted + pending honouring edits/deletes, `buildSentenceEdits` buckets, new-term context-sentence seeding, `isDirty`; AI auto-fill group — `claimAutoFill()` gating on both settings/`hasAi`/empty-field, one-shot on a second call, a new term with both settings on, `fetchIpa`/`aiTranslateWord` results counting as dirty, and `fetchIpa(onlyIfEmpty: true)` dropping a result that arrives after the user typed, via a `_FakeAiService extends AiExplanationService`)
  - `test/services/sync_service_test.dart` — Sync layer: `validatePayload` (all domains), `applyEvent` (LWW newer/older/equal-timestamp, tombstone delete + resurrect, ignore-duplicate, term atomicity), `term_sentence` LWW + skip-when-parent-missing + tombstone/resurrect; collectors with timestamp windowing (`collectLanguages`, `collectTerms` `updated_at` window, `collectTermSentences`, `collectTombstones`); uses `sqflite_common_ffi` in-memory DB with the full current schema
  - `test/datasources/database_migrations_test.dart` — v21 → v22, v22 → v23, v23 → v24, v24 → v25 and v25 → v26 upgrades on a real file DB: orphan cleanup, `updated_at` backfill, `sync_tombstones` creation, `text_words`/`text_word_index` creation with no backfill, stale `new_*` FK repair (data + indexes preserved, enforcement live afterwards, no-op on a healthy schema), live FK cascade, `is_continuous` column add + EPUB-collection backfill (idempotent no-op when the column or the `collections` table is already up to date, since `onUpgrade` chains every branch unconditionally regardless of the target version); v25 → v26 adds `term_sentences.updated_at` + backfills legacy `terms.sentence` rows (idempotent, no-op when the column already exists); v26 → v27 adds `terms.ipa` (idempotent, no-op when the column already exists, no backfill)
  - `test/domain/hanzi_writer/` — Hanzi Writer port: `stroke_matcher_golden_test.dart` (100% parity with the JS oracle on `test/fixtures/stroke_match_golden.json.gz`), geometry, stroke-data parsing, positioner round-trip, `StrokeQuiz` (hint after 3 misses, backwards strokes, force-accept, ignored single points); `test/services/stroke_data_service_test.dart` (asset hit makes no HTTP call, CDN URL encoding, 404/network errors, memory cache, failures not cached); `test/widgets/svg_path_parser_test.dart` (every radical path parses, unsupported commands throw), `stroke_quiz_animation_test.dart` (fade/hint/flash timings), `stroke_quiz_widget_test.dart` (loaded event, drawn 一 completes, reversed 一 is a backwards mistake, a sub-slop dab is a mistake, a tap is ignored, changing `character` without a key restarts, load error + Retry, ticker stops after `pumpAndSettle`)
  - `test/widgets/library_draggable_test.dart` (grid + list: touch swipe scrolls, long-press-then-move drops, hold-release opens options, tap opens, mouse drags immediately, right-click opens options)
  - `test/widgets/language_edit_screen_test.dart` covers the Advanced tab (legacy value shown as default, invalid regex blocks save, reset, word field disabled for character-split languages) and the System Dictionary switch (hidden for new languages and off-Apple, shown for an existing language on iOS, Save persists it); `test/services/dictionary_service_test.dart` (virtual entry first on iOS/macOS, absent when switched off, on Android and on the host platform, never in `getAllDictionaries`); `test/widgets/system_dictionary_lookup_test.dart` (native `lookUp` call with trimmed word and no route, `PlatformException` → error SnackBar, `dictionaryDisplayName`); `test/utils/dictionary_entity_test.dart` (`Dictionary.system`/`isSystem`); `settings_service_test.dart` `systemDictionaryEnabled` and dictionary page settings groups; `test/utils/dictionary_page_style_test.dart` (`buildDarkenCss` inverted background hex + media re-invert); `test/widgets/dictionary_settings_section_test.dart` (both switches render and fire callbacks; `DictionaryWebViewScreen` itself is not widget-tested since `WebViewWidget` needs a platform implementation); widget tests are otherwise not yet comprehensive (default `widget_test.dart` is a leftover)
- **Platform notes**: Tests use `sqflite_common_ffi` for in-memory SQLite on all platforms (no platform-specific setup required)
- **Running specific tests**: `flutter test test/services/review_service_test.dart`
- **CI requirement**: All tests must pass before merging (`flutter analyze` + `flutter test` in GitHub Actions)

## CI/CD

- **GitHub Actions**: `.github/workflows/ci.yml` — runs `flutter analyze` and `flutter test` on push/PR to main; only triggers on changes to `lib/`, `test/`, platform dirs, `pubspec.*`, or the workflow file itself. The test job apt-installs `pkg-config libgtk-3-dev libx11-dev libxi-dev` first: `cnativeapi` (via `window_manager` → `nativeapi_flutter`) compiles native code in a build hook that `flutter test` runs for the Linux host
- Xcode Cloud: `ios/ci_scripts/ci_post_clone.sh` and `macos/ci_scripts/ci_post_clone.sh`
- macOS ephemeral xcfilelists must be committed (excluded from gitignore via negation pattern)

## Lint rules

- Base: `package:flutter_lints/flutter.yaml`
- `flutter analyze` must report no issues before committing

## Workflow rules

- After every large change, run `flutter analyze` and `flutter test` and fix all issues before finishing.
- After any considerable architectural change (new layers, new packages, changed data flow), update this file to reflect the new state.
