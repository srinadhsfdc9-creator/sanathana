import 'dart:io';

void main() {
  final assetsDir = Directory('assets');
  final libDir = Directory('lib');

  if (!assetsDir.existsSync() || !libDir.existsSync()) {
    print('Missing directories');
    return;
  }

  // Get all files in lib (dart files)
  final libFiles = libDir.listSync(recursive: true).whereType<File>().toList();

  // Read all text content from lib files
  final allLibText = StringBuffer();
  for (var file in libFiles) {
    if (file.path.endsWith('.dart')) {
      allLibText.write(file.readAsStringSync());
    }
  }

  final libTextStr = allLibText.toString();

  // Get all assets
  final assetFiles =
      assetsDir.listSync(recursive: true).whereType<File>().toList();

  int unusedCount = 0;
  int unusedSize = 0;

  print('--- Unused Assets ---');
  for (var asset in assetFiles) {
    final fileName = asset.uri.pathSegments.last;

    // Check if filename exists anywhere in the dart code
    if (!libTextStr.contains(fileName)) {
      final size = asset.lengthSync();
      print('${asset.path} ($size bytes)');
      unusedCount++;
      unusedSize += size;
    }
  }

  print('\nTotal unused assets: $unusedCount');
  print(
      'Total unused size: ${(unusedSize / 1024 / 1024).toStringAsFixed(2)} MB');
}
