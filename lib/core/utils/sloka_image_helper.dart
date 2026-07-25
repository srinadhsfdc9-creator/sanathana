/// Maps sloka deity categories to existing local asset images.
class SlokaImageHelper {
  SlokaImageHelper._();

  static const Map<String, String> _categoryToAsset = {
    'shiva': 'assets/images/festival_shivaratri.png',
    'vishnu': 'assets/images/festival_holi.png',
    'krishna': 'assets/images/festival_holi.png',
    'devi': 'assets/images/festival_navratri.png',
    'shakti': 'assets/images/festival_navratri.png',
    'durga': 'assets/images/festival_navratri.png',
    'ganesh': 'assets/images/festival_ganesh.png',
    'ganesha': 'assets/images/festival_ganesh.png',
    'hanuman': 'assets/images/temple_kashi_vishwanath.png',
    'murugan': 'assets/images/temple_ramanathaswamy.png',
    'surya': 'assets/images/festival_diwali.png',
    'other': 'assets/images/om_cosmic.png',
  };

  static const String _fallback = 'assets/images/om_cosmic.png';

  /// Returns the best-matching local asset for a [deityCategory] string.
  static String resolve(String deityCategory) {
    final key = deityCategory.toLowerCase().trim();
    if (_categoryToAsset.containsKey(key)) return _categoryToAsset[key]!;
    // Partial match (e.g. "surya / savitar")
    for (final entry in _categoryToAsset.entries) {
      if (key.contains(entry.key)) return entry.value;
    }
    return _fallback;
  }
}
