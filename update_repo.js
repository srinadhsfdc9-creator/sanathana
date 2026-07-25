const fs = require('fs');

const filePath = 'lib/data/repositories/scripture_repository.dart';
let content = fs.readFileSync(filePath, 'utf8');

const imports = `import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/scripture_model.dart';
import 'gita_lessons_data.dart';
import 'ramayana_lessons_data.dart';
`;

content = content.replace("import 'package:cloud_firestore/cloud_firestore.dart';\nimport '../models/scripture_model.dart';", imports);

function replaceChapters(content, scriptureId, replacement) {
    const startIndex = content.indexOf(`id: '${scriptureId}'`);
    if (startIndex === -1) {
        console.log(`Scripture ${scriptureId} not found`);
        return content;
    }

    const chaptersStart = content.indexOf('chapters: [', startIndex);
    if (chaptersStart === -1) {
        console.log(`Chapters not found for ${scriptureId}`);
        return content;
    }

    let braceCount = 0;
    let chaptersEnd = -1;
    for (let i = chaptersStart + 10; i < content.length; i++) {
        if (content[i] === '[') braceCount++;
        else if (content[i] === ']') {
            braceCount--;
            if (braceCount === 0) {
                chaptersEnd = i;
                break;
            }
        }
    }

    if (chaptersEnd !== -1) {
        return content.substring(0, chaptersStart) + `chapters: ${replacement}` + content.substring(chaptersEnd + 1);
    }
    return content;
}

content = replaceChapters(content, 'scripture_01_bhagavad_gita', 'gitaLessons');
content = replaceChapters(content, 'scripture_02_ramayana', 'ramayanaLessons');

fs.writeFileSync(filePath, content, 'utf8');
console.log('Done replacing chapters!');
