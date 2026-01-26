

class UserModel {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final List<String> allergies;
  final List<String> emergencyContacts;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.allergies = const [],
    this.emergencyContacts = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'allergies': allergies,
      'emergencyContacts': emergencyContacts,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      allergies: json['allergies'],
      emergencyContacts: List<String>.from(json['emergencyContacts'] ?? []),
    );
  }
}