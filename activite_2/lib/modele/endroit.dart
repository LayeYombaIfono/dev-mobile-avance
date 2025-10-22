class Endroit {
  final String id;
  final String nom;
  final String? imagePath;
  final double? latitude;
  final double? longitude;

  Endroit({
    required this.id,
    required this.nom,
    this.imagePath,
    this.latitude,
    this.longitude,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nom': nom,
      'imagePath': imagePath,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Endroit.fromMap(Map<String, Object?> map) {
    double? parseDouble(dynamic v) {
      if (v == null) return null;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      if (v is String) return double.tryParse(v);
      return null;
    }

    final lonRaw = map['longitude'] ?? map['logitude'];
    return Endroit(
      id: map['id'] as String,
      nom: map['nom'] as String,
      imagePath: map['imagePath'] as String?,
      latitude: parseDouble(map['latitude']),
      longitude: parseDouble(lonRaw),
    );
  }
}