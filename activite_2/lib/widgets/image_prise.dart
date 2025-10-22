import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
   final void Function(File image) onphotoSelectionne;
   
  const ImagePrise({super.key, required this.onphotoSelectionne});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoselectionne;

   Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoprise = await imagePicker.pickImage(source: ImageSource.camera);

    if (photoprise == null) return;

    setState(() {
       _photoselectionne = File(photoprise.path);
    });

    widget.onphotoSelectionne(_photoselectionne!);
  }

  @override
  Widget build(BuildContext context) {
    return   _photoselectionne == null
        ? TextButton.icon(
            icon: const Icon(Icons.camera, color: Colors.blue, size: 30,),
            label: const Text('Prendre photo', style: TextStyle(color: Colors.black45),),
            onPressed: _prendrePhoto,
          )
        : GestureDetector(
            onTap: _prendrePhoto,
            child: Image.file(
              _photoselectionne!,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          );
  }
}