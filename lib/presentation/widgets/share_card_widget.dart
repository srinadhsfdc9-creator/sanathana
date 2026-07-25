import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/sloka_model.dart';

class ShareCardWidget extends StatefulWidget {
  final SlokaModel sloka;
  final String lang;

  const ShareCardWidget({super.key, required this.sloka, required this.lang});

  @override
  State<ShareCardWidget> createState() => _ShareCardWidgetState();
}

class _ShareCardWidgetState extends State<ShareCardWidget> {
  final _repaintKey = GlobalKey();
  bool _sharing = false;

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final boundary = _repaintKey.currentContext!.findRenderObject()
          as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/sloka_share.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text:
            '${widget.sloka.localizedTitle(widget.lang)}\n\n${widget.sloka.localizedSanskrit(widget.lang)}\n\n— Sanatana Darshan',
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // The card to be captured
        RepaintBoundary(
          key: _repaintKey,
          child: _ShareCardContent(
            sloka: widget.sloka,
            lang: widget.lang,
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: _sharing ? null : _share,
          icon: const Icon(Icons.share),
          label: Text(_sharing ? 'Preparing...' : 'Share on WhatsApp'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF25D366), // WhatsApp green
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
        ),
      ],
    );
  }
}

class _ShareCardContent extends StatelessWidget {
  final SlokaModel sloka;
  final String lang;

  const _ShareCardContent({required this.sloka, required this.lang});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryDark,
            AppColors.primary,
            Color(0xFFFF8C40),
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Om symbol
          const Text(
            'ॐ',
            style: TextStyle(
              fontFamily: 'NotoSerifDevanagari',
              fontSize: 56,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 8),
          // Title
          Text(
            sloka.localizedTitle(lang),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.goldLight,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          // Divider
          Container(height: 1, color: AppColors.goldLight.withAlpha(102)),
          const SizedBox(height: 16),
          // Sanskrit text
          Text(
            sloka.localizedSanskrit(lang),
            textAlign: TextAlign.center,
            style: AppTypography.sanskritOnDark.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 16),
          // Divider
          Container(height: 1, color: AppColors.goldLight.withAlpha(102)),
          const SizedBox(height: 12),
          // Translation
          Text(
            sloka.translation(lang),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.creamWhite,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          // Footer
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ॐ ',
                style: TextStyle(
                  fontFamily: 'NotoSerifDevanagari',
                  color: AppColors.goldLight,
                  fontSize: 14,
                ),
              ),
              Text(
                'Sanatana Darshan',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
