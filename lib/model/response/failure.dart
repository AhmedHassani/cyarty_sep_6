class Failure {
  String message;
  Map<String, dynamic> errors;
  String statusCode;

  Failure({
    String? message,
    required this.errors,
    required this.statusCode,
  }) : message = message ?? "";
}
