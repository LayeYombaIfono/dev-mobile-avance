import 'dart:io';

import 'package:activite_2/modele/endroit.dart';
import 'package:activite_2/vue/endroit_detail.dart';
import 'package:flutter/material.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;
  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text(
          'Pas d\'endroits favoris pour le moment 😎',
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
      );
    }

    Future<void> openDetail(BuildContext ctx, Endroit e) async {
      try {
        await Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => EndroitDetail(endroit: e)),
        );
      } catch (err, stack) {
        debugPrint('Erreur navigation vers détail: $err\n$stack');
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Impossible d\'ouvrir le détail')));
      }
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        final hasImage = endroit.imagePath != null && File(endroit.imagePath!).existsSync();

        return ListTile(
          leading: hasImage
              ? InkWell(
                customBorder: const CircleBorder(),
                onTap: () async {
                  final path = endroit.imagePath!;
                  final file = File(path);
                  try {
                    if (!await file.exists()) {
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fichier image introuvable')));
                      return;
                    }
                    final len = await file.length();
                    const maxSafe = 5 * 1024 * 1024; // 5 MB
                    if (len > maxSafe) {
                      // éviter décodage massif par défaut — prévenir ou proposer d'ouvrir
                      final ok = await showDialog<bool>(
                        // ignore: use_build_context_synchronously
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Image volumineuse'),
                          content: const Text('L\'image est très grosse et peut faire planter l\'app. Ouvrir quand même ?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Non')),
                            TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Oui',style:TextStyle(color: Colors.blue) ,)),
                          ],
                        ),
                      );
                      if (ok != true) return;
                    }
                    // navigation protégée
                    await Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => EndroitDetail(endroit: endroit)),
                    );
                  } catch (err, stack) {
                    debugPrint('Erreur ouverture détail : $err\n$stack');
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Impossible d\'ouvrir le détail')));
                  }
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: FileImage(File(endroit.imagePath!)),
                  backgroundColor: Colors.grey[200],
                ),
              )
            : const CircleAvatar(child: Icon(Icons.place)),
          title: Text(endroit.nom),
          onTap: () => openDetail(context, endroit),
        );
      },
    );
  }
}