/// Request payload for End User & Government Login (SRS UC-AUTH-01 & 02).
class LoginRequestModel {
  const LoginRequestModel({
    required this.identifier,
    required this.password,
    this.portalType = 'PRAVASI_OR_ORGANISATION',
  });

  final String identifier;
  final String password;
  final String portalType;

  Map<String, dynamic> toJson() {
    return {
      'identifier': identifier.trim(),
      'password': password,
      'portalType': portalType,
    };
  }
}
