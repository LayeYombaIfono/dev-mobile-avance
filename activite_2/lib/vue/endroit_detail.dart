import 'dart:io';

import 'package:activite_2/modele/endroit.dart';
import 'package:flutter/material.dart';
import 'map_page.dart';

class EndroitDetail extends StatelessWidget {
  final Endroit endroit;
  const EndroitDetail({super.key, required this.endroit});

  @override
  Widget build(BuildContext context) {
    final hasImage = endroit.imagePath != null;

    return Scaffold(
      appBar: AppBar(title: Text(endroit.nom)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (hasImage)
              FutureBuilder<bool>(
                future: File(endroit.imagePath!).exists(),
                builder: (ctx, snap) {
                  if (snap.connectionState != ConnectionState.done) {
                    return Container(width: double.infinity, height: 250, color: Colors.grey[200]);
                  }
                  if (snap.hasError || snap.data != true) {
                    return Container(
                      width: double.infinity,
                      height: 250,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image, size: 64),
                    );
                  }
                  // Optionnel : éviter d'afficher images > 15MB
                  return FutureBuilder<int>(
                    future: File(endroit.imagePath!).length(),
                    builder: (c2, snapLen) {
                      if (snapLen.connectionState != ConnectionState.done) {
                        return Container(width: double.infinity, height: 250, color: Colors.grey[200]);
                      }
                      final len = snapLen.data ?? 0;
                      if (len > 15 * 1024 * 1024) {
                        return Container(
                          width: double.infinity,
                          height: 250,
                          color: Colors.grey[200],
                          child: const Center(child: Text('Image trop volumineuse')),
                        );
                      }
                      // affichage normal, avec errorBuilder pour éviter crash de Flutter
                      return Image.file(
                        File(endroit.imagePath!),
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, error, stack) => Container(
                          width: double.infinity,
                          height: 250,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image, size: 64),
                        ),
                      );
                    },
                  );
                },
              )
            else
              Container(
                width: double.infinity,
                height: 250,
                color: Colors.grey[200],
                child: const Icon(Icons.place, size: 64),
              ),
            const SizedBox(height: 10),
            Text(
              endroit.nom,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (endroit.latitude != null && endroit.longitude != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.map),
                  label: const Text('Voir sur la carte'),
                  onPressed: () async {
                    try {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => MapPage(
                            id: endroit.id,
                            lat: endroit.latitude!,
                            lng: endroit.longitude!,
                          ),
                        ),
                      );
                    } catch (err, stack) {
                      debugPrint('Erreur ouverture carte: $err\n$stack');
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Impossible d\'afficher la carte')));
                    }
                  },
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}