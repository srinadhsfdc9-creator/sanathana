class ScriptTransliterator {
  /// Converts a Devanagari string to Telugu script.
  /// Works by shifting the Unicode code points for the standard Brahmic characters.
  static String devanagariToTelugu(String devanagari) {
    StringBuffer telugu = StringBuffer();
    for (int i = 0; i < devanagari.length; i++) {
      int code = devanagari.codeUnitAt(i);
      if (code >= 0x0900 && code <= 0x097F) {
        if (code == 0x0950) {
          // Special case for Om
          telugu.write('ఓం');
        } else {
          telugu.writeCharCode(code + 0x0300);
        }
      } else {
        telugu.writeCharCode(code);
      }
    }
    return telugu.toString();
  }

  /// Transliterates based on the target language code
  static String transliterate(String text, String lang) {
    if (lang == 'te') {
      return devanagariToTelugu(text);
    }
    // Hindi/Sanskrit uses Devanagari natively
    // For English, it usually requires a dictionary or complex mapping to Romanize.
    // Since the models already have a 'transliteration' field for English Romanization,
    // this utility just handles script conversion between Brahmic scripts.
    return text;
  }
}
