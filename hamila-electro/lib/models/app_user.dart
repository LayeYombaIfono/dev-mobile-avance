class AppUser {
  final String uid;
  final String fullName;
  final String phone;
  final String email;
  final DateTime createdAt;

  AppUser({
    required this.uid,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.createdAt,
  });

  // Firestore → Dart
  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'],
      fullName: map['fullName'],
      phone: map['phone'],
      email: map['email'],
      createdAt: (map['createdAt']).toDate(),
    );
  }

  // Dart → Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'phone': phone,
      'email': email,
      'createdAt': createdAt,
    };
  }
}
