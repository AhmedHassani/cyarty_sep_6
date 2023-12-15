import "dart:convert";

class RegisterResponse {
  String name;
  String phone;
  String otp;
  RegisterResponse({
    required this.name,
    required this.phone,
    required this.otp,
  });

  RegisterResponse copyWith({
    String? name,
    String? phone,
    String? otp,
  }) {
    return RegisterResponse(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "phone": phone,
      "otp": otp,
    };
  }

  factory RegisterResponse.fromMap(Map<String, dynamic> map) {
    return RegisterResponse(
      name: map["name"] ?? "",
      phone: map["phone"] ?? "",
      otp: map["otp"] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory RegisterResponse.fromJson(String source) =>
      RegisterResponse.fromMap(json.decode(source));

  @override
  String toString() =>
      "RegisterResponse(name: $name, phone: $phone, Otp: $otp)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is RegisterResponse &&
        other.name == name &&
        other.phone == phone &&
        other.otp == otp;
  }

  @override
  int get hashCode => name.hashCode ^ phone.hashCode ^ otp.hashCode;
}
