import 'package:flutter_riverpod/legacy.dart';
import 'package:gestion_endroit_favoris/database/endroits_info_db.dart';
import 'package:gestion_endroit_favoris/models/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super([]){
    _loadEndroits();
  }

  Future<void> _loadEndroits() async{
    final endroits = await EndroitsInfoDB.getEndroit();
    state = endroits;
  }

  Future<void> ajoutEndroit(String nom, {String? imagePath}) async{
    final nouvelEndroit = Endroit.nouveau(nom: nom, imagePath: imagePath);
    await EndroitsInfoDB.insertEndroit(nouvelEndroit);
    state = [nouvelEndroit, ...state];
  }

  Future<void> supprimerEndroit(String id) async {
    await EndroitsInfoDB.deleteEndroit(id);
    state = state.where((e)=> e.id !=id).toList();
  }
}

final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
      (ref) => EndroitsUtilisateur(),
    );
