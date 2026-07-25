import re

file_path = 'c:/Users/user/OneDrive/Desktop/Santhana/sanatana_darshan/lib/data/repositories/scripture_repository.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Add imports if not present
imports = """import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/scripture_model.dart';
import 'gita_lessons_data.dart';
import 'ramayana_lessons_data.dart';
"""
content = re.sub(r"import 'package:cloud_firestore/cloud_firestore\.dart';\nimport '\.\./models/scripture_model\.dart';", imports, content)

# Replace Gita chapters
gita_pattern = r"(?s)(id: 'scripture_01_bhagavad_gita',.*?chapters: )\[.*?\](,.*?estimatedVerses: 700)"
content = re.sub(gita_pattern, r'\1gitaLessons\2', content)

# Replace Ramayana chapters
ramayana_pattern = r"(?s)(id: 'scripture_02_ramayana',.*?chapters: )\[.*?\](,.*?estimatedVerses: 24000)"
content = re.sub(ramayana_pattern, r'\1ramayanaLessons\2', content)

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)
print('Done!')
