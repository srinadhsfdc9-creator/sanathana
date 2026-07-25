import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';

class NetworkBadge extends StatelessWidget {
  final String network;
  final int? index;

  const NetworkBadge({super.key, required this.network, this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.goldLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        Formatters.networkBadge(network, index),
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: AppColors.deepBrown,
        ),
      ),
    );
  }
}
