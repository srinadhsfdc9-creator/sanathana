import 'package:cloud_firestore/cloud_firestore.dart';

class RiverGhat {
  final String name;
  final String location;
  final String significance;
  final String rituals;

  const RiverGhat({
    required this.name,
    required this.location,
    required this.significance,
    required this.rituals,
  });

  factory RiverGhat.fromMap(Map<String, dynamic> map) => RiverGhat(
        name: map['name'] ?? '',
        location: map['location'] ?? '',
        significance: map['significance'] ?? '',
        rituals: map['rituals'] ?? '',
      );
}

class PushkaramInfo {
  final int yearCycle;
  final int lastYear;
  final int nextYear;
  final String description;

  const PushkaramInfo({
    required this.yearCycle,
    required this.lastYear,
    required this.nextYear,
    required this.description,
  });

  factory PushkaramInfo.fromMap(Map<String, dynamic> map) => PushkaramInfo(
        yearCycle: map['yearCycle'] ?? 12,
        lastYear: map['lastYear'] ?? 0,
        nextYear: map['nextYear'] ?? 0,
        description: map['description'] ?? '',
      );
}

class RiverModel {
  final String id;
  final Map<String, String> name;
  final Map<String, String> description;
  final String origin;
  final String length;
  final List<String> states;
  final List<RiverGhat> ghats;
  final PushkaramInfo? pushkaram;
  final List<String> nearbyTemples;
  final List<Map<String, String>> images;

  const RiverModel({
    required this.id,
    required this.name,
    required this.description,
    required this.origin,
    required this.length,
    required this.states,
    required this.ghats,
    this.pushkaram,
    required this.nearbyTemples,
    required this.images,
  });

  String localizedName(String lang) => name[lang] ?? name['en'] ?? id;

  factory RiverModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RiverModel.fromMap(data, doc.id);
  }

  factory RiverModel.fromMap(Map<String, dynamic> data, String id) {
    return RiverModel(
      id: id,
      name: Map<String, String>.from(data['name'] ?? {}),
      description: Map<String, String>.from(data['description'] ?? {}),
      origin: data['origin'] ?? '',
      length: data['length'] ?? '',
      states: List<String>.from(data['states'] ?? []),
      ghats: (data['ghats'] as List<dynamic>? ?? [])
          .map((e) => RiverGhat.fromMap(e as Map<String, dynamic>))
          .toList(),
      pushkaram: data['pushkaram'] != null
          ? PushkaramInfo.fromMap(data['pushkaram'])
          : null,
      nearbyTemples: List<String>.from(data['nearbyTemples'] ?? []),
      images: (data['images'] as List<dynamic>? ?? [])
          .map((e) => Map<String, String>.from(e as Map))
          .toList(),
    );
  }
}
