class UserModel {
  final String uid;
  final String email;
  final String name;
  final String profile;
  final String registrationDate;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.profile,
    required this.registrationDate,
  });

  factory UserModel.fromMap(Map<dynamic, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      profile: map['profile'] ?? '',
      registrationDate: map['registrationDate'] ?? '',
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'profile': profile,
      'registrationDate': registrationDate,
    };
  }
}