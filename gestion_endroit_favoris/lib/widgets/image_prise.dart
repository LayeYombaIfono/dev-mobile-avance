import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePrise extends StatefulWidget {
  final void Function(File image) onPhotoSelectionne;

  const ImagePrise({super.key, required this.onPhotoSelectionne});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendPhoto() async {
    final status = await Permission.camera.request();
    final mediaStatus = await Permission.photos.request();

    if (!status.isGranted || !mediaStatus.isGranted) {
      _afficheDialoguePermissionRefusee(); // Affiche les paramètres
      return;
    }

    // try
    try {
      setState(() {
        _photoSelectionnee = null;
      });

      final picker = ImagePicker();
      final photoPrise = await picker.pickImage(source: ImageSource.camera);

      if (photoPrise == null) return;

      final imageFile = File(photoPrise.path);
      if (!imageFile.existsSync()) return;

      if (mounted) {
        setState(() {
          _photoSelectionnee = imageFile;
        });
        widget.onPhotoSelectionne(imageFile);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Photo capturé avec succès')),
        );
      }
    } catch (e) {
      debugPrint('Erreur caméra $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erreur lors de la prise de photo')),
      );
    }
  }

  /*
    Méthode pour affiche les paramétres
    de téléphone d'utilisateur
   */
  void _afficheDialoguePermissionRefusee() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permission requise'),
        content: const Text(
          'Pour prendre une photo, l\'application a besoin d\'accéder à la caméra et aux fichiers. '
          'Veuillez autoriser ces permissions dans les paramètres de votre appareil.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.of(context).pop();
            },
            child: const Text('Ouvrir les paramètres'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _photoSelectionnee == null
            ? TextButton.icon(
                onPressed: _prendPhoto,
                icon: Icon(Icons.camera, size: 28, color: Colors.blue),
                label: const Text(
                  'Prendre photo',
                  style: TextStyle(fontSize: 20, color: Colors.black45),
                ),
              )
            : GestureDetector(
                onTap: _prendPhoto,
                child: Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: const Offset(0, 4)
                      )
                    ],
                    border: Border.all(color: Colors.blueAccent, width: 3)
                  ),
                  child: ClipOval(
                    child: Image.file(
                      _photoSelectionnee!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
        if(_photoSelectionnee != null)
          TextButton.icon(onPressed: (){
            setState(() {
              _photoSelectionnee = null;
            });
          },
            icon: const Icon(Icons.delete, color: Colors.red,),    
              label: const Text('Supprimer la photo')
          )
      ],
    );
  }
}
