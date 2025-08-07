import 'package:filmeo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension LocalizationUtils on BuildContext {
  AppLocalizations get l10n {
    return AppLocalizations.of(this);
  }
}
