class NewPasswordRequest {
  String newPassword;
  String phone;
  String otp;

  NewPasswordRequest({
    required this.newPassword,
    required this.phone,
    required this.otp,
  });
}
