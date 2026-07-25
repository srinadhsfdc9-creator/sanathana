import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static String formatDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  static String formatTime(String time24) {
    try {
      final parts = time24.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final dt = DateTime(2000, 1, 1, hour, minute);
      return DateFormat('h:mm a').format(dt);
    } catch (_) {
      return time24;
    }
  }

  static String formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  static String networkBadge(String network, int? index) {
    final name = _networkName(network);
    if (index != null && index > 0) return '$name $index';
    return name;
  }

  static String _networkName(String network) {
    const names = {
      'jyotirlinga': 'Jyotirlinga',
      'shaktiPeetha': 'Shakti Peetha',
      'shakti_peetha': 'Shakti Peetha',
      'charDham': 'Char Dham',
      'char_dham': 'Char Dham',
      'pancharama': 'Pancharama',
      'divyaDesam': 'Divya Desam',
      'navagraha': 'Navagraha',
      'ashtaVinayaka': 'Ashta Vinayaka',
      'saaptaPuri': 'Saapta Puri',
      'panchBhoota': 'Pancha Bhoota',
      'iskcon': 'ISKCON',
    };
    return names[network] ?? network.capitalize();
  }
}

extension _StringCap on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
