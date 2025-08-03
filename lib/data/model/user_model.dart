class UserModel {
  final String email;
  final String password;
  final String name;
  final String id;

  UserModel({
    required this.email,
    required this.password,
    required this.name,
    required this.id,
  });
  Map<String, dynamic > toJson(){
    return {
      'email': email,
      'password': password,
      'name': name,
      'id': id,
    };
  }
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'],
      password: json['password'],
      name: json['name'],
      id: json['id'],
    );
  }
}
