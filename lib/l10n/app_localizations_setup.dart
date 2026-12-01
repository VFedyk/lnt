import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

import 'generated/app_localizations.dart';

/// Localization delegates for the app and widget tests.
///
/// Use this instead of the generated `AppLocalizations.localizationsDelegates`:
/// the gen-l10n template still pulls the Material/Cupertino delegates from
/// `flutter_localizations`, where they are deprecated in favour of
/// `material_ui` / `cupertino_ui`.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

const List<Locale> appSupportedLocales = AppLocalizations.supportedLocales;
