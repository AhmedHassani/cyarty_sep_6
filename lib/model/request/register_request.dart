class RegisterRequest {
  String name;
  String phone;
  String password;
  String cPassword;
  String userType;

  RegisterRequest({
    required this.name,
    required this.phone,
    required this.password,
    required this.cPassword,
    required this.userType,
  });
}
