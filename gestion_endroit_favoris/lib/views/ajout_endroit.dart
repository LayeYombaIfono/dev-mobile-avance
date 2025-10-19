import 'package:flutter/material.dart';
import 'package:gestion_endroit_favoris/providers/endroits_provider.dart';
import 'package:gestion_endroit_favoris/widgets/image_prise.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}


class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  String? _imagePath;

  //
  void _enregistrerEndroit(){
    final nom = _nomController.text;
    if(nom.isEmpty)return;

    ref.read(endroitsProvider.notifier).ajoutEndroit(nom, imagePath:_imagePath);
    Navigator.of(context).pop();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajout d\'un nouveau endroit',
        style: TextStyle(fontSize: 16, color: Colors.blue),),),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(20),
              child: TextField(
                style: TextStyle(fontSize: 18),
                controller: _nomController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15))
                  ),
                  prefixIconColor: Colors.black54,
                  hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                  prefixIcon: Icon(Icons.place),
                  labelText: 'Nom d\'endroit',
                  labelStyle: TextStyle(color: Colors.black87, fontSize: 15),
                  hintText: 'Saisissez le nom de l\'endroit',
                )
              ),
            ),
            const SizedBox(height: 20,),
                ImagePrise(
                  onPhotoSelectionne: (image){
                    setState(() {
                      _imagePath = image.path;
                    });
                  }),
              const SizedBox(height: 30,),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                elevation: 0,
                iconColor: Colors.white,
                padding: EdgeInsets.only(bottom: 16, top: 16, left: 20, right: 20)
              ),
                onPressed: _enregistrerEndroit,
                icon: Icon(Icons.add),
                label: Text('Ajouter un nouveau endroit', style: TextStyle(color: Colors.white),)
            )
          ],
        ),
      ),
    );
  }
}


