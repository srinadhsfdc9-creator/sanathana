import 'dart:io';

void main() async {
  final file = File('lib/data/repositories/scripture_repository.dart');
  var content = await file.readAsString();

  final imports = '''import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/scripture_model.dart';
import 'gita_lessons_data.dart';
import 'ramayana_lessons_data.dart';
''';

  content = content.replaceFirst(
      "import 'package:cloud_firestore/cloud_firestore.dart';\nimport '../models/scripture_model.dart';",
      imports);

  final gitaRegExp = RegExp(
      r"(id: 'scripture_01_bhagavad_gita',.*?chapters: )\[.*?\](,.*?estimatedVerses: 700)",
      dotAll: true);
  content = content.replaceFirstMapped(
      gitaRegExp, (match) => "\${match.group(1)}gitaLessons\${match.group(2)}");

  final ramayanaRegExp = RegExp(
      r"(id: 'scripture_02_ramayana',.*?chapters: )\[.*?\](,.*?estimatedVerses: 24000)",
      dotAll: true);
  content = content.replaceFirstMapped(ramayanaRegExp,
      (match) => "\${match.group(1)}ramayanaLessons\${match.group(2)}");

  await file.writeAsString(content);
  print('Done!');
}
