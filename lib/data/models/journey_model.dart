import 'package:cloud_firestore/cloud_firestore.dart';

class JourneyModel {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final String route;
  final String? networkKey;

  const JourneyModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.route,
    this.networkKey,
  });

  factory JourneyModel.fromMap(Map<String, dynamic> map, String id) {
    return JourneyModel(
      id: id,
      title: map['title'] ?? '',
      subtitle: map['subtitle'] ?? '',
      image: map['image'] ?? '',
      route: map['route'] ?? '',
      networkKey: map['networkKey'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'image': image,
      'route': route,
      if (networkKey != null) 'networkKey': networkKey,
    };
  }

  factory JourneyModel.fromFirestore(DocumentSnapshot doc) {
    return JourneyModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }
}
