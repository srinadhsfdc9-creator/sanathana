import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/temple_model.dart';
import '../../providers/app_providers.dart';
import '../../widgets/deity_chip.dart';
import '../../widgets/network_badge.dart';

class TempleMapScreen extends ConsumerStatefulWidget {
  const TempleMapScreen({super.key});

  @override
  ConsumerState<TempleMapScreen> createState() => _TempleMapScreenState();
}

class _TempleMapScreenState extends ConsumerState<TempleMapScreen> {
  GoogleMapController? _mapController;
  TempleModel? _selected;
  Set<Marker> _markers = {};
  String? _networkFilter;

  static const _defaultCenter = LatLng(22.0, 79.0); // India center

  @override
  Widget build(BuildContext context) {
    final templatesAsync = ref.watch(jyotirlingasProvider);
    final lang = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Temple Map'),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: Stack(
        children: [
          templatesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (temples) {
              _updateMarkers(temples, lang);
              return GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: _defaultCenter,
                  zoom: 5.5,
                ),
                markers: _markers,
                onMapCreated: (c) => _mapController = c,
                mapType: MapType.normal,
                myLocationButtonEnabled: true,
                myLocationEnabled: true,
              );
            },
          ),
          // Selected temple bottom sheet
          if (_selected != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _TempleBottomSheet(
                temple: _selected!,
                lang: lang,
                onClose: () => setState(() => _selected = null),
              ),
            ),
        ],
      ),
    );
  }

  void _updateMarkers(List<TempleModel> temples, String lang) {
    _markers = temples.map((t) {
      return Marker(
        markerId: MarkerId(t.id),
        position: LatLng(t.location.lat, t.location.lng),
        infoWindow: InfoWindow(title: t.localizedName(lang)),
        onTap: () {
          setState(() => _selected = t);
          _mapController?.animateCamera(
            CameraUpdate.newLatLng(
              LatLng(t.location.lat, t.location.lng),
            ),
          );
        },
      );
    }).toSet();
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Saffron handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Filter by Network',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'jyotirlinga',
                'shaktiPeetha',
                'charDham',
                'pancharama',
                'divyaDesam',
              ]
                  .map((n) => FilterChip(
                        label: Text(n),
                        selected: _networkFilter == n,
                        onSelected: (_) {
                          setState(() {
                            _networkFilter = _networkFilter == n ? null : n;
                          });
                          Navigator.pop(context);
                        },
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TempleBottomSheet extends StatelessWidget {
  final TempleModel temple;
  final String lang;
  final VoidCallback onClose;

  const _TempleBottomSheet({
    required this.temple,
    required this.lang,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.creamWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(temple.localizedName(lang),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('${temple.location.city}, ${temple.location.state}',
                        style: const TextStyle(color: AppColors.warmGray)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        DeityChip(category: temple.deityCategory, small: true),
                        const SizedBox(width: 6),
                        if (temple.network != 'other')
                          NetworkBadge(
                              network: temple.network,
                              index: temple.networkIndex),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              onClose();
              Navigator.pushNamed(context, '/temples/${temple.id}');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('View Details'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
