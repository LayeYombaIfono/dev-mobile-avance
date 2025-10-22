import 'dart:io';

import 'package:activite_2/providers/endroits_utilisateurs.dart';
import 'package:activite_2/widgets/image_prise.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => AjoutEndroitState();
}

class AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;

  Future<Position> _getPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw Exception('Service désactivé');

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied)
        throw Exception('Permission réfusée');
    }
    return await Geolocator.getCurrentPosition();
  }

  void _enregistrerEndroit() async {
    final nomSaisi = _nomController.text;
    if (nomSaisi.isEmpty || _imageSelectionnee == null) return;

    final position = await _getPosition();

    await ref
        .read(endroitsProvider.notifier)
        .ajoutEndroit(
          nomSaisi,
          _imageSelectionnee,
          position.latitude,
          position.longitude,
        );

    // ignore: use_build_context_synchronously
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ajout d\'un nouveau endroit',
          style: TextStyle(color: Colors.blueAccent, fontSize: 20),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              TextField(
                controller: _nomController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(color: Colors.black38),
                  ),
                  prefixIcon: Icon(Icons.place, color: Colors.blueAccent),

                  labelText: 'Nom d\'endroit',
                  hintStyle: TextStyle(fontSize: 16, color: Colors.black54),
                  hintText: 'Saisir le nom de l\'endroit',
                ),
              ),
              const SizedBox(height: 30),
              ImagePrise(
                onphotoSelectionne: (image) {
                  _imageSelectionnee = image;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _enregistrerEndroit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                icon: Icon(Icons.add),
                label: const Text(
                  'Ajouter un nouveau endroit',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
