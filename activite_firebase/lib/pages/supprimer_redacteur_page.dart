import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'redacteur_info_page.dart';

class SupprimerRedacteurPage extends StatefulWidget {
  final String redacteurId;

  const SupprimerRedacteurPage({super.key, required this.redacteurId});

  @override
  State<SupprimerRedacteurPage> createState() => _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState extends State<SupprimerRedacteurPage> {
  bool _isLoading = false;

  Future<void> _confirmerSuppression(BuildContext context) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmation'),
        content: const Text('Voulez-vous vraiment supprimer ce rédacteur ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmation == true) {
      setState(() => _isLoading = true);

      await FirebaseFirestore.instance
          .collection('redacteurs')
          .doc(widget.redacteurId)
          .delete();

      setState(() => _isLoading = false);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Suppression réussie'),
          content: const Text('Le rédacteur a été supprimé.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Ferme le dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RedacteurInfoPage()),
                );
              },
              child: const Text(
                'Voir la liste',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white70,
        title: const Text(
          'Supprimer le Rédacteur',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Êtes-vous sûr de vouloir supprimer ce rédacteur ?',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                onPressed: _isLoading
                    ? null
                    : () => _confirmerSuppression(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.delete, color: Colors.white),
                label: Text(
                  _isLoading
                      ? 'Suppression en cours...'
                      : 'Supprimer le rédacteur',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
