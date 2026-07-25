import 'package:flutter/material.dart';

/// Single source of truth for all hero banners available in the app.
/// Used by both the home screen carousel and the banner picker in Settings.
class HeroBanner {
  final String id;
  final String assetPath;
  final String fallbackAsset;
  final String title;
  final String subtitle;
  final String tag;
  final Color accentColor;
  final String route;
  final String mood; // short descriptor shown in the picker

  const HeroBanner({
    required this.id,
    required this.assetPath,
    required this.fallbackAsset,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.accentColor,
    required this.route,
    required this.mood,
  });
}

/// All 17 AI-generated hero banners.
const List<HeroBanner> kAllHeroBanners = [
  // ── Original 12 ─────────────────────────────────────────────────────────────
  HeroBanner(
    id: 'kedarnath',
    assetPath: 'assets/images/hero_kedarnath_moonlight.png',
    fallbackAsset: 'assets/images/temple_kedarnath.png',
    title: 'Kedarnath',
    subtitle: 'Snow peaks, moonlight & glowing temple lamps',
    tag: 'JYOTIRLINGA',
    accentColor: Color(0xFF82AAFF),
    route: '/temples/jyotirlinga_kedarnath',
    mood: 'Moonlit · Serene',
  ),
  HeroBanner(
    id: 'somnath',
    assetPath: 'assets/images/hero_somnath_sunrise.png',
    fallbackAsset: 'assets/images/somnath.jpg',
    title: 'Somnath',
    subtitle: 'Waves, golden sunrise & divine ocean darshan',
    tag: 'JYOTIRLINGA',
    accentColor: Color(0xFFFFB347),
    route: '/temples/jyotirlinga_somnath',
    mood: 'Golden · Oceanic',
  ),
  HeroBanner(
    id: 'kashi',
    assetPath: 'assets/images/hero_kashi_aarti.png',
    fallbackAsset: 'assets/images/temple_kashi_vishwanath.png',
    title: 'Kashi Vishwanath',
    subtitle: 'Ganga Aarti, floating diyas & sacred fire',
    tag: 'JYOTIRLINGA',
    accentColor: Color(0xFFFF8C00),
    route: '/temples/jyotirlinga_kashi_vishwanath',
    mood: 'Fire · Devotion',
  ),
  HeroBanner(
    id: 'tirumala',
    assetPath: 'assets/images/hero_tirumala_dawn.png',
    fallbackAsset: 'assets/images/temple_default.png',
    title: 'Tirumala Balaji',
    subtitle: 'Early morning mist, bells & pilgrim lights',
    tag: 'DIVYA DESAM',
    accentColor: Color(0xFFFFD700),
    route: '/temples',
    mood: 'Dawn · Mystical',
  ),
  HeroBanner(
    id: 'mahakal',
    assetPath: 'assets/images/hero_mahakaleshwar_bhasma.png',
    fallbackAsset: 'assets/images/temple_mahakaleshwar.png',
    title: 'Mahakaleshwar',
    subtitle: 'Bhasma Aarti, sacred ash & mystic flames',
    tag: 'JYOTIRLINGA',
    accentColor: Color(0xFF9B59B6),
    route: '/temples/jyotirlinga_mahakaleshwar',
    mood: 'Dark · Mystical',
  ),
  HeroBanner(
    id: 'vaishno',
    assetPath: 'assets/images/hero_vaishno_devi.png',
    fallbackAsset: 'assets/images/temple_shakti_default.png',
    title: 'Vaishno Devi',
    subtitle: 'Mountain trail lights & divine night glow',
    tag: 'SHAKTI PEETHA',
    accentColor: Color(0xFFE91E8C),
    route: '/temples',
    mood: 'Night · Pilgrimage',
  ),
  HeroBanner(
    id: 'badrinath',
    assetPath: 'assets/images/hero_badrinath_sunrise.png',
    fallbackAsset: 'assets/images/temple_badrinath.png',
    title: 'Badrinath',
    subtitle: 'Himalayan sunrise & golden temple glow',
    tag: 'CHAR DHAM',
    accentColor: Color(0xFF4FC3F7),
    route: '/temples',
    mood: 'Sunrise · Himalayan',
  ),
  HeroBanner(
    id: 'rameswaram',
    assetPath: 'assets/images/hero_rameswaram_corridor.png',
    fallbackAsset: 'assets/images/temple_ramanathaswamy.png',
    title: 'Rameswaram',
    subtitle: 'Infinite corridors & warm lamp ocean views',
    tag: 'JYOTIRLINGA',
    accentColor: Color(0xFF80CBC4),
    route: '/temples/jyotirlinga_ramanathaswamy',
    mood: 'Warm · Oceanic',
  ),
  HeroBanner(
    id: 'jagannath',
    assetPath: 'assets/images/hero_jagannath_rathyatra.png',
    fallbackAsset: 'assets/images/temple_default.png',
    title: 'Jagannath Puri',
    subtitle: 'Rath Yatra, royal colors & festive divinity',
    tag: 'CHAR DHAM',
    accentColor: Color(0xFF4169E1),
    route: '/temples',
    mood: 'Festive · Royal',
  ),
  HeroBanner(
    id: 'arunachala',
    assetPath: 'assets/images/hero_arunachaleswara_deepam.png',
    fallbackAsset: 'assets/images/temple_mahakaleshwar.png',
    title: 'Arunachaleswara',
    subtitle: 'Deepam on the hill, fire & mystical orange',
    tag: 'SHIVA TEMPLE',
    accentColor: Color(0xFFFF6B35),
    route: '/temples',
    mood: 'Fire · Sacred',
  ),
  HeroBanner(
    id: 'om_cosmic',
    assetPath: 'assets/images/hero_om_cosmic.png',
    fallbackAsset: 'assets/images/om_cosmic.png',
    title: 'ॐ Cosmic',
    subtitle: 'Stars, gold particles & sacred vibration',
    tag: 'DIVINE',
    accentColor: Color(0xFFFFD700),
    route: '/slokas',
    mood: 'Cosmic · Abstract',
  ),
  HeroBanner(
    id: 'kailash',
    assetPath: 'assets/images/hero_kailash_shiva.png',
    fallbackAsset: 'assets/images/temple_kedarnath.png',
    title: 'Mount Kailash',
    subtitle: 'Shiva silhouette, moonlight & transcendence',
    tag: 'KAILASA',
    accentColor: Color(0xFFC0C0C0),
    route: '/temples',
    mood: 'Meditative · Premium',
  ),

  // ── AI Suggestions — 5 new ───────────────────────────────────────────────────
  HeroBanner(
    id: 'kumbh',
    assetPath: 'assets/images/hero_kumbh_aerial.png',
    fallbackAsset: 'assets/images/temple_default.png',
    title: 'Kumbh Mela',
    subtitle: 'Millions at Triveni Sangam, saffron & sacred waters',
    tag: 'MAHAKUMBH',
    accentColor: Color(0xFFFF6F00),
    route: '/temples',
    mood: 'Epic · Humanity',
  ),
  HeroBanner(
    id: 'haridwar',
    assetPath: 'assets/images/hero_haridwar_dusk.png',
    fallbackAsset: 'assets/images/temple_default.png',
    title: 'Har Ki Pauri',
    subtitle: 'Haridwar Ganga Aarti at golden dusk',
    tag: 'HARIDWAR',
    accentColor: Color(0xFFFFAB40),
    route: '/temples',
    mood: 'Majestic · Calm',
  ),
  HeroBanner(
    id: 'gopuram',
    assetPath: 'assets/images/hero_gopuram_closeup.png',
    fallbackAsset: 'assets/images/temple_default.png',
    title: 'Sacred Gopuram',
    subtitle: 'Ancient Dravidian carvings in golden light',
    tag: 'SOUTH INDIA',
    accentColor: Color(0xFFD4A373),
    route: '/temples',
    mood: 'Artistic · Textural',
  ),
  HeroBanner(
    id: 'lotus',
    assetPath: 'assets/images/hero_lotus_cosmic.png',
    fallbackAsset: 'assets/images/om_cosmic.png',
    title: 'Sacred Lotus',
    subtitle: 'Divine bloom on cosmic waters — Vishnu\'s grace',
    tag: 'DIVINE',
    accentColor: Color(0xFFF8BBD0),
    route: '/slokas',
    mood: 'Timeless · Abstract',
  ),
];

/// Default banner IDs shown when user hasn't customised yet.
const Set<String> kDefaultHeroBannerIds = {
  'kashi',
  'kedarnath',
  'om_cosmic',
  'kailash',
};
