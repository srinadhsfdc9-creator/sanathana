/// Maps temple IDs (and network fallbacks) to local asset images.
/// Priority: exact ID match → network-type match → generic fallback.
class TempleImageHelper {
  TempleImageHelper._();

  // ── Exact ID → asset ──────────────────────────────────────────────────────
  static const Map<String, String> _idToAsset = {
    // Jyotirlingas
    'jyotirlinga_somnath': 'assets/images/somnath.jpg',
    'jyotirlinga_mallikarjuna': 'assets/images/temple_mallikarjuna.png',
    'jyotirlinga_mahakaleshwar': 'assets/images/temple_mahakaleshwar.png',
    'jyotirlinga_omkareshwar': 'assets/images/temple_omkareshwar.png',
    'jyotirlinga_kedarnath': 'assets/images/temple_kedarnath.png',
    'jyotirlinga_bhimashankar': 'assets/images/temple_bhimashankar.png',
    'jyotirlinga_kashi_vishwanath': 'assets/images/temple_kashi_vishwanath.png',
    'jyotirlinga_trimbakeshwar': 'assets/images/temple_trimbakeshwar.png',
    'jyotirlinga_tryambakeshwar': 'assets/images/temple_trimbakeshwar.png',
    'jyotirlinga_vaidyanath': 'assets/images/temple_vaidyanath.png',
    'jyotirlinga_nageshwar': 'assets/images/temple_nageshwar.png',
    'jyotirlinga_ramanathaswamy': 'assets/images/temple_ramanathaswamy.png',
    'jyotirlinga_ghrishneshwar': 'assets/images/temple_ghrishneshwar.png',

    // Char Dham
    'chardham_badrinath': 'assets/images/hero_badrinath_sunrise.png',
    'chardham_kedarnath': 'assets/images/temple_kedarnath.png',
    'chardham_gangotri': 'assets/images/temple_kedarnath.png',
    'chardham_yamunotri': 'assets/images/temple_kedarnath.png',
    'chardham_dwarka': 'assets/images/temple_nageshwar.png',
    'chardham_puri': 'assets/images/temple_ramanathaswamy.png',
    'chardham_rameswaram': 'assets/images/temple_rameshwaram.png',

    // Shakti Peethas
    'shaktipeetha_kamakhya': 'assets/images/temple_kamakhya.png',
    'shaktipeetha_vishalakshi': 'assets/images/temple_vishalakshi.png',
    'shaktipeetha_ambaji': 'assets/images/temple_ambaji.png',
    'shaktipeetha_srisailam': 'assets/images/temple_bhramaramba.png',
    'shaktipeetha_vaishno_devi': 'assets/images/hero_vaishno_devi.png',
    'shaktipeetha_kalighat': 'assets/images/temple_shakti_default.png',
    'shaktipeetha_dakshineswar': 'assets/images/temple_shakti_default.png',
    'shaktipeetha_vindhyavasini': 'assets/images/temple_shakti_default.png',

    // Well-known others
    'tirupati_balaji': 'assets/images/temple_default.png',
    'shirdi_sai': 'assets/images/temple_default.png',
    'guruvayur': 'assets/images/temple_default.png',
  };

  // ── Network-level fallbacks ───────────────────────────────────────────────
  static const Map<String, String> _networkToAsset = {
    'jyotirlinga': 'assets/images/temple_mahakaleshwar.png',
    'shaktiPeetha': 'assets/images/temple_shakti_default.png',
    'shakti_peetha': 'assets/images/temple_shakti_default.png',
    'charDham': 'assets/images/temple_kedarnath.png',
    'char_dham': 'assets/images/temple_kedarnath.png',
    'pancharama': 'assets/images/temple_mallikarjuna.png',
    'divyaDesam': 'assets/images/temple_ramanathaswamy.png',
  };

  static const String _fallback = 'assets/images/temple_default.png';

  /// Returns the best-matching local asset path for [templeId] and [network].
  static String resolve(String templeId, String network) {
    // 1. Exact ID match
    if (_idToAsset.containsKey(templeId)) return _idToAsset[templeId]!;

    // 2. Try partial ID match (e.g. id contains key segment)
    for (final entry in _idToAsset.entries) {
      if (templeId.contains(entry.key.split('_').last)) return entry.value;
    }

    // 3. Network-level fallback
    if (_networkToAsset.containsKey(network)) return _networkToAsset[network]!;

    // 4. Final generic fallback
    return _fallback;
  }
}
