import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/location_data.dart';
import '../widgets/custom_marker.dart';
import '../widgets/location_info_card.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  bool _isAtTelkom = true;
  bool _isAnimating = false;
  bool _showCard = false;

  LocationData get _current =>
      _isAtTelkom ? telkomUniversity : bragaStreet;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        setState(() {
          _showCard = true;
        });
      }
    });
  }

  Future<void> _navigate() async {
    if (_isAnimating) return;

    HapticFeedback.lightImpact();

    setState(() {
      _isAnimating = true;
      _showCard = false;
    });

    await Future.delayed(const Duration(milliseconds: 250));

    final target =
        _isAtTelkom ? bragaStreet : telkomUniversity;

    _mapController.move(
      target.coordinates,
      target.zoom,
    );

    setState(() {
      _isAtTelkom = !_isAtTelkom;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      setState(() {
        _showCard = true;
        _isAnimating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// MAP
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: telkomUniversity.coordinates,
              initialZoom: telkomUniversity.zoom,
              minZoom: 5,
              maxZoom: 18,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.example.bandung_explore',
              ),

              MarkerLayer(
                markers: _buildMarkers(),
              ),
            ],
          ),

          /// TOP GRADIENT
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 110,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xF2FFFFFF),
                    Color(0x00FFFFFF),
                  ],
                ),
              ),
            ),
          ),

          /// HEADER
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                20,
                16,
                20,
                0,
              ),
              child: Row(
                children: [

                  /// TITLE
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bandung Explore',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                          letterSpacing: -0.5,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        'Bandung City Guide',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  AnimatedContainer(
                    duration:
                        const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.black.withOpacity(0.06),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _current.icon,
                          size: 16,
                          color: _current.color,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          _isAtTelkom
                              ? 'Telkom University'
                              : 'Braga',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// INFO CARD
          Positioned(
            bottom: 110,
            left: 0,
            right: 0,
            child: LocationInfoCard(
              location: _current,
              isVisible: _showCard,
            ),
          ),

          /// BUTTON
          Positioned(
            bottom: 36,
            left: 20,
            right: 20,
            child: GestureDetector(
              onTap: _isAnimating ? null : _navigate,
              child: AnimatedContainer(
                duration:
                    const Duration(milliseconds: 250),
                height: 58,
                decoration: BoxDecoration(
                  color: _current.color,
                  borderRadius:
                      BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color:
                          _current.color.withOpacity(0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(
                  child: _isAnimating
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isAtTelkom
                                  ? Icons.explore_rounded
                                  : Icons.school_rounded,
                              color: Colors.white,
                              size: 20,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              _isAtTelkom
                                  ? 'Explore Braga'
                                  : 'Back to Telkom University',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight:
                                    FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Marker> _buildMarkers() {
    return [
      Marker(
        point: telkomUniversity.coordinates,
        width: 120,
        height: 80,
        alignment: Alignment.bottomCenter,
        child: CustomMarker(
          color: telkomUniversity.color,
          icon: telkomUniversity.icon,
          label: 'Telkom University',
        ),
      ),

      Marker(
        point: bragaStreet.coordinates,
        width: 100,
        height: 80,
        alignment: Alignment.bottomCenter,
        child: CustomMarker(
          color: bragaStreet.color,
          icon: bragaStreet.icon,
          label: 'Braga',
        ),
      ),
    ];
  }
}