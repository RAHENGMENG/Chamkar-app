class UserModel {
  String id;
  String name;
  String email;
  String password;
  String role;
  bool isApproved;
  String? shopName;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.isApproved,
    this.shopName,
  });
}