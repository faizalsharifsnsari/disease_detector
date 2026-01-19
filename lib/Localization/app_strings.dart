import 'package:flutter/material.dart';

class AppStrings {
  // 🔹 Resolve correct language key (hi vs hi_latn)
  static String _langKey(BuildContext context) {
    final locale = Localizations.localeOf(context);

    if (locale.languageCode == 'hi' && locale.scriptCode == 'LATN') {
      return 'hi_latn';
    }
    return locale.languageCode;
  }

  // 🔹 Generic text fetcher
  static String _text(BuildContext context, String key) {
    final lang = _langKey(context);
    return _localizedValues[lang]?[key] ?? _localizedValues['en']?[key] ?? key;
  }

  // 🔹 Public getters
  static String appTitle(BuildContext context) => _text(context, 'appTitle');

  static String scanLeaf(BuildContext context) => _text(context, 'scanLeaf');
  static String lastScanResult(BuildContext context) =>
      _text(context, 'lastScanResult');

  static String selectCrop(BuildContext context) =>
      _text(context, 'selectCrop');
  static String temperature(BuildContext context) =>
      _text(context, 'temperature');
  static String humidity(BuildContext context) => _text(context, 'humidity');
  static String soil(BuildContext context) => _text(context, 'soil');

  // 🔹 All translations
  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'CropCare AI',
      'scanLeaf': 'Scan Leaf',
      'selectCrop': 'Select Crop',
      'lastScanResult': 'Last Scan Result',
      'temperature': 'Temperature',
      'humidity': 'Humidity',
      'soil': 'Soil',
    },
    'hi': {
      'appTitle': 'क्रॉपकेयर एआई',
      'scanLeaf': 'पत्ता स्कैन करें',
      'selectCrop': 'फसल चुनें',
      'lastScanResult': 'पिछला स्कैन परिणाम',
      'temperature': 'तापमान',
      'humidity': 'नमी',
      'soil': 'मिट्टी',
    },
    'hi_latn': {
      'appTitle': 'CropCare AI',
      'scanLeaf': 'Patta scan karo',
      'selectCrop': 'Fasal chuno',
      'lastScanResult': 'Pichhla scan result',
      'temperature': 'Taapmaan',
      'humidity': 'Nami',
      'soil': 'Mitti',
    },
    'mr': {
      'appTitle': 'क्रॉपकेअर एआय',
      'scanLeaf': 'पान स्कॅन करा',
      'selectCrop': 'पीक निवडा',
      'lastScanResult': 'मागील स्कॅन निकाल',
      'temperature': 'तापमान',
      'humidity': 'आर्द्रता',
      'soil': 'माती',
    },
  };
}
