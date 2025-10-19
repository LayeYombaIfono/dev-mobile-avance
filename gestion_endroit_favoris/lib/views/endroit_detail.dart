import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestion_endroit_favoris/models/endroit.dart';
import 'package:gestion_endroit_favoris/providers/endroits_provider.dart';

class EndroitDetail extends ConsumerWidget {
  final Endroit endroit;

  const EndroitDetail({super.key, required this.endroit});

  void _confirmerSuppression(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cet endroit ?'),
        content: const Text(
          'Cette action est irréversible. Voulez-vous continuer ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              ref.read(endroitsProvider.notifier).supprimerEndroit(endroit.id);
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasImage =
        endroit.imagePath != null && File(endroit.imagePath!).existsSync();

    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom, style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmerSuppression(context, ref),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: hasImage
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Image.file(
                      File(endroit.imagePath!),
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    endroit.nom,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              )
            : Center(
                child: Text(
                  endroit.nom,
                  style: const TextStyle(fontSize: 22, color: Colors.grey),
                ),
              ),
      ),
    );
  }
}
