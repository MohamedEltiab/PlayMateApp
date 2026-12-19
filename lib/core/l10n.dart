import 'package:flutter/widgets.dart';

/// A text in both app languages.
class L {
  final String en;
  final String ar;
  const L(this.en, this.ar);
}

extension L10n on BuildContext {
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';

  String t(String en, String ar) => isArabic ? ar : en;

  String l(L text) => isArabic ? text.ar : text.en;
}
