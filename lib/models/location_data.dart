import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class LocationData {
  final String name;
  final String address;
  final String category;
  final LatLng coordinates;
  final double zoom;
  final Color color;
  final IconData icon;

  const LocationData({
    required this.name,
    required this.address,
    required this.category,
    required this.coordinates,
    required this.zoom,
    required this.color,
    required this.icon,
  });
}

const LocationData telkomUniversity = LocationData(
  name: 'Telkom University',
  address: 'Jl. Telekomunikasi No.1, Bandung',
  category: 'Campus',
  coordinates: LatLng(-6.9734941, 107.6299634),
  zoom: 15.5,
  color: Color(0xFFB42318),
  icon: Icons.school_rounded,
);

const LocationData bragaStreet = LocationData(
  name: 'Braga',
  address: 'Jl. Braga, Sumur Bandung',
  category: 'Tourism',
  coordinates: LatLng(-6.917464, 107.609810),
  zoom: 16,
  color: Color(0xFF2563EB),
  icon: Icons.location_city_rounded,
);