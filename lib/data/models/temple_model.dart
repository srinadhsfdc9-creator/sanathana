import 'package:cloud_firestore/cloud_firestore.dart';

class TempleTimings {
  final String open;
  final String close;

  const TempleTimings({required this.open, required this.close});

  factory TempleTimings.fromMap(Map<String, dynamic> map) => TempleTimings(
        open: map['open'] ?? '',
        close: map['close'] ?? '',
      );

  Map<String, dynamic> toMap() => {'open': open, 'close': close};
}

class TempleLocation {
  final double lat;
  final double lng;
  final Map<String, String> address;
  final String city;
  final String state;
  final String pincode;

  const TempleLocation({
    required this.lat,
    required this.lng,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
  });

  factory TempleLocation.fromMap(Map<String, dynamic> map) => TempleLocation(
        lat: (map['lat'] ?? 0).toDouble(),
        lng: (map['lng'] ?? 0).toDouble(),
        address: Map<String, String>.from(map['address'] ?? {}),
        city: map['city'] ?? '',
        state: map['state'] ?? '',
        pincode: map['pincode'] ?? '',
      );
}

class TempleImage {
  final String url;
  final String caption;
  final bool isPrimary;

  const TempleImage({
    required this.url,
    required this.caption,
    required this.isPrimary,
  });

  factory TempleImage.fromMap(Map<String, dynamic> map) {
    var rawUrl = map['url'] ?? '';
    if (rawUrl.contains('Somnath_temple_of_Gujarat')) {
      rawUrl = 'assets/images/somnath.jpg';
    }
    return TempleImage(
      url: rawUrl,
      caption: map['caption'] ?? '',
      isPrimary: map['isPrimary'] ?? false,
    );
  }
}

class HowToReach {
  final String byRoad;
  final String byTrain;
  final String byAir;
  final String nearestRailway;
  final String nearestAirport;
  final String distanceFromCity;

  const HowToReach({
    required this.byRoad,
    required this.byTrain,
    required this.byAir,
    required this.nearestRailway,
    required this.nearestAirport,
    required this.distanceFromCity,
  });

  factory HowToReach.fromMap(Map<String, dynamic> map) => HowToReach(
        byRoad: map['byRoad'] ?? '',
        byTrain: map['byTrain'] ?? '',
        byAir: map['byAir'] ?? '',
        nearestRailway: map['nearestRailway'] ?? '',
        nearestAirport: map['nearestAirport'] ?? '',
        distanceFromCity: map['distanceFromCity'] ?? '',
      );
}

class ShaktiPeethaInfo {
  final String goddessName;
  final String bhairavanName;
  final String satiBodyPart;
  final String originalText;

  const ShaktiPeethaInfo({
    required this.goddessName,
    required this.bhairavanName,
    required this.satiBodyPart,
    required this.originalText,
  });

  factory ShaktiPeethaInfo.fromMap(Map<String, dynamic> map) =>
      ShaktiPeethaInfo(
        goddessName: map['goddessName'] ?? '',
        bhairavanName: map['bhairavanName'] ?? '',
        satiBodyPart: map['satiBodyPart'] ?? '',
        originalText: map['originalText'] ?? '',
      );
}

class TempleModel {
  final String id;
  final Map<String, String> name;
  final String deity;
  final String deityCategory;
  final String network;
  final int? networkIndex;
  final TempleLocation location;
  final Map<String, String> description;
  final Map<String, String> history;
  final Map<String, String> significance;
  final TempleTimings? morningTimings;
  final TempleTimings? eveningTimings;
  final String? specialDays;
  final String dressCode;
  final String prasad;
  final String entryFee;
  final bool photoAllowed;
  final bool mobileAllowed;
  final String bestSeason;
  final HowToReach? howToReach;
  final List<TempleImage> images;
  final String? videoUrl;
  final String? officialWebsite;
  final List<String> nearbyTemples;
  final List<String> relatedSlokas;
  final ShaktiPeethaInfo? shaktiPeetha;
  final String dataQuality;
  final DateTime? createdAt;

  const TempleModel({
    required this.id,
    required this.name,
    required this.deity,
    required this.deityCategory,
    required this.network,
    this.networkIndex,
    required this.location,
    required this.description,
    required this.history,
    required this.significance,
    this.morningTimings,
    this.eveningTimings,
    this.specialDays,
    required this.dressCode,
    required this.prasad,
    required this.entryFee,
    required this.photoAllowed,
    required this.mobileAllowed,
    required this.bestSeason,
    this.howToReach,
    required this.images,
    this.videoUrl,
    this.officialWebsite,
    required this.nearbyTemples,
    required this.relatedSlokas,
    this.shaktiPeetha,
    required this.dataQuality,
    this.createdAt,
  });

  String localizedName(String lang) => name[lang] ?? name['en'] ?? id;
  String localizedDescription(String lang) =>
      description[lang] ?? description['en'] ?? '';

  String? get primaryImageUrl {
    try {
      return images.firstWhere((i) => i.isPrimary).url;
    } catch (_) {
      return images.isNotEmpty ? images.first.url : null;
    }
  }

  factory TempleModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TempleModel.fromMap(data, doc.id);
  }

  static String _mapImagePromptToAssetPath(String id, String prompt) {
    final idLower = id.toLowerCase();
    if (idLower.contains('somnath')) return 'assets/images/somnath.jpg';
    if (idLower.contains('mallikarjuna'))
      return 'assets/images/temple_mallikarjuna.png';
    if (idLower.contains('mahakaleshwar'))
      return 'assets/images/temple_mahakaleshwar.png';
    if (idLower.contains('omkareshwar'))
      return 'assets/images/temple_omkareshwar.png';
    if (idLower.contains('kedarnath'))
      return 'assets/images/temple_kedarnath.png';
    if (idLower.contains('bhimashankar'))
      return 'assets/images/temple_bhimashankar.png';
    if (idLower.contains('kashi') || idLower.contains('vishwanath'))
      return 'assets/images/temple_kashi_vishwanath.png';
    if (idLower.contains('trimbakeshwar'))
      return 'assets/images/temple_trimbakeshwar.png';
    if (idLower.contains('vaidyanath'))
      return 'assets/images/temple_vaidyanath.png';
    if (idLower.contains('nageshwar'))
      return 'assets/images/temple_nageshwar.png';
    if (idLower.contains('rameswaram') || idLower.contains('ramanathaswamy'))
      return 'assets/images/temple_ramanathaswamy.png';
    if (idLower.contains('ghrishneshwar'))
      return 'assets/images/temple_ghrishneshwar.png';
    if (idLower.contains('badrinath'))
      return 'assets/images/temple_badrinath.png';
    if (idLower.contains('shaktipeetha'))
      return 'assets/images/temple_shakti_default.png';
    return 'assets/images/temple_default.png';
  }

  factory TempleModel.fromMap(Map<String, dynamic> data, String id) {
    final timings = data['timings'] as Map<String, dynamic>?;

    // Support flat location from JSON
    final locationMap = data['location'] as Map<String, dynamic>? ??
        {
          'lat': (data['latitude'] ?? 0.0).toDouble(),
          'lng': (data['longitude'] ?? 0.0).toDouble(),
          'city': data['city'] ?? '',
          'state': data['state'] ?? '',
          'address': {
            'en': data['city'] != null && data['state'] != null
                ? '${data['city']}, ${data['state']}'
                : ''
          },
          'pincode': data['pincode'] ?? '',
        };

    // Support separate description fields
    final descMap = data['description'] != null
        ? Map<String, String>.from(data['description'])
        : (data['longDescription'] != null
            ? Map<String, String>.from(data['longDescription'])
            : (data['shortDescription'] != null
                ? Map<String, String>.from(data['shortDescription'])
                : <String, String>{}));

    // Support bestTimeToVisit map to bestSeason string
    String bestSeasonStr = '';
    if (data['bestSeason'] is String) {
      bestSeasonStr = data['bestSeason'] ?? '';
    } else if (data['bestTimeToVisit'] is Map) {
      bestSeasonStr = data['bestTimeToVisit']['en'] ?? '';
    }

    // Support shaktiPeethaInfo translation
    Map<String, dynamic>? shaktiPeethaData;
    if (data['shaktiPeetha'] != null) {
      shaktiPeethaData = Map<String, dynamic>.from(data['shaktiPeetha']);
    } else if (data['shaktiPeethaInfo'] != null) {
      final info = Map<String, dynamic>.from(data['shaktiPeethaInfo']);
      shaktiPeethaData = {
        'satiBodyPart': info['bodyPart'] ?? '',
        'goddessName': info['shaktiName'] ?? '',
        'bhairavanName': info['bhairavaName'] ?? '',
        'originalText': '',
      };
    }

    // Support loading images from prompts if images list is absent
    final imagesList = <dynamic>[];
    if (data['images'] != null) {
      imagesList.addAll(data['images'] as List<dynamic>);
    } else {
      if (data['heroImagePrompt'] != null) {
        imagesList.add({
          'url':
              _mapImagePromptToAssetPath(id, data['heroImagePrompt'] as String),
          'caption': data['name'] != null ? (data['name']['en'] ?? '') : '',
          'isPrimary': true,
        });
      }
      if (data['galleryImagePrompts'] != null) {
        for (final prompt in data['galleryImagePrompts'] as List<dynamic>) {
          imagesList.add({
            'url': _mapImagePromptToAssetPath(id, prompt as String),
            'caption': prompt as String,
            'isPrimary': false,
          });
        }
      }
    }

    return TempleModel(
      id: id,
      name: Map<String, String>.from(data['name'] ?? {}),
      deity: data['deity'] ?? '',
      deityCategory: data['deityCategory'] ?? 'other',
      network: data['network'] ?? 'other',
      networkIndex: data['networkIndex'],
      location: TempleLocation.fromMap(locationMap),
      description: descMap,
      history: Map<String, String>.from(data['history'] ?? {}),
      significance: Map<String, String>.from(
          data['significance'] ?? (data['spiritualSignificance'] ?? {})),
      morningTimings: timings?['morning'] != null
          ? TempleTimings.fromMap(timings!['morning'])
          : null,
      eveningTimings: timings?['evening'] != null
          ? TempleTimings.fromMap(timings!['evening'])
          : null,
      specialDays: timings?['specialDays'],
      dressCode: data['dressCode'] ?? '',
      prasad: data['prasad'] ?? '',
      entryFee: data['entryFee'] ?? 'Free',
      photoAllowed: data['photoAllowed'] ?? true,
      mobileAllowed: data['mobileAllowed'] ?? true,
      bestSeason: bestSeasonStr,
      howToReach: data['howToReach'] != null
          ? HowToReach.fromMap(data['howToReach'] as Map<String, dynamic>)
          : null,
      images: imagesList
          .map((e) => TempleImage.fromMap(e as Map<String, dynamic>))
          .toList(),
      videoUrl: data['videoUrl'],
      officialWebsite: data['officialWebsite'],
      nearbyTemples: List<String>.from(data['nearbyTemples'] ?? []),
      relatedSlokas: List<String>.from(data['relatedSlokas'] ?? []),
      shaktiPeetha: shaktiPeethaData != null
          ? ShaktiPeethaInfo.fromMap(shaktiPeethaData)
          : null,
      dataQuality: data['dataQuality'] ?? 'draft',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
