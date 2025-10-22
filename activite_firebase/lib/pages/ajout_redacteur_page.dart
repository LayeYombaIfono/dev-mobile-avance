import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'redacteur_info_page.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _isLoading = false;

  Future<void> _ajouterRedacteur() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final nom = _nomController.text.trim();
      final specialite = _specialiteController.text.trim();

      await FirebaseFirestore.instance.collection('redacteurs').add({
        'nom': nom,
        'specialite': specialite,
      });

      setState(() => _isLoading = false);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Ajout Réussi'),
          content: const Text('Le rédacteur a été ajouté avec succès !'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Ferme le dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RedacteurInfoPage()),
                );
              },
              child: const Text('Voir la liste'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white70,
        title: const Text(
          'Ajouter un Rédacteur',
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
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom du Rédacteur',
                  hintText: 'Veuillez entrer le nom',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ce champ est obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _specialiteController,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  hintText: 'Veuillez entrer la spécialité',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ce champ est obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 200,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _ajouterRedacteur,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.add, color: Colors.white),
                  label: Text(
                    _isLoading ? 'Ajout en cours...' : 'Ajouter',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
