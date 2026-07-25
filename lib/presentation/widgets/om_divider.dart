import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'animations/premium_animations.dart';

class OmDivider extends StatelessWidget {
  final Color? color;
  const OmDivider({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.gold;
    return OmShockwave(
      child: Row(
        children: [
          Expanded(child: Divider(color: c.withAlpha(128), thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'ॐ',
              style: TextStyle(
                fontFamily: 'NotoSerifDevanagari',
                fontSize: 18,
                color: c,
              ),
            ),
          ),
          Expanded(child: Divider(color: c.withAlpha(128), thickness: 1)),
        ],
      ),
    );
  }
}
