import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class DeityChip extends StatelessWidget {
  final String category;
  final bool small;

  const DeityChip({super.key, required this.category, this.small = false});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.deityColor(category);
    final label = _label(category);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6 : 10,
        vertical: small ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(77)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: small ? 10 : 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _label(String cat) {
    const labels = {
      'shiva': 'Shiva',
      'vishnu': 'Vishnu',
      'devi': 'Devi',
      'shakti': 'Shakti',
      'ganesh': 'Ganesh',
      'murugan': 'Murugan',
      'hanuman': 'Hanuman',
      'other': 'Other',
    };
    return labels[cat.toLowerCase()] ?? cat;
  }
}
