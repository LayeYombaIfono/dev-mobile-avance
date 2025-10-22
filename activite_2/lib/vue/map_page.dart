import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatelessWidget {
  final String id;
  final double lat;
  final double lng;
  const MapPage({super.key, required this.id, required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    // Isoler la carte dans sa propre route et capturer les erreurs synchrones
    try {
      final map = GoogleMap(
        initialCameraPosition: CameraPosition(target: LatLng(lat, lng), zoom: 14),
        markers: {
          Marker(markerId: MarkerId(id), position: LatLng(lat, lng)),
        },
      );
      return Scaffold(
        appBar: AppBar(title: const Text('Carte')),
        body: SizedBox(height: double.infinity, child: map),
      );
    } catch (err, stack) {
      debugPrint('Erreur GoogleMap build: $err\n$stack');
      return Scaffold(
        appBar: AppBar(title: const Text('Carte')),
        body: const Center(child: Text('La carte n\'est pas disponible')),
      );
    }
  }
}