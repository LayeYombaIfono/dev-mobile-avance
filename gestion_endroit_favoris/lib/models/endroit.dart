import 'package:uuid/uuid.dart';

class Endroit {
  final String id;
  final String nom;
  final String? imagePath;

  Endroit({required this.id, required this.nom, this.imagePath});

  factory Endroit.nouveau({required nom, String? imagePath}) {
    return Endroit(id: const Uuid().v4(), nom: nom, imagePath: imagePath);
  }
}
