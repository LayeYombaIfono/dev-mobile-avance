import 'dart:io';

import 'package:activite_2/modele/endroit.dart';
import 'package:activite_2/service/database_service.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateurs():super([]){
    chargerEndroits();
  }
  
  Future<void> chargerEndroits() async {
    final endroitsCharges = await DatabaseService.getEndroits();
    state =endroitsCharges;
  }
  
  Future<void> ajoutEndroit(String nom, File? image, double?lat, double?long)async {
   final id= const Uuid().v4();
   final nouveauEndroit = Endroit(id: id, nom: nom, imagePath: image?.path, latitude: lat, longitude: long);
   await DatabaseService.insertEndroit(nouveauEndroit);
   state = [nouveauEndroit, ...state];

  }
} 

final endroitsProvider = StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>(
  (ref) => EndroitsUtilisateurs(),
);