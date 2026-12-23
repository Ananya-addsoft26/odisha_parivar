/// Registration categories supported by Odisha Paribar SRS Section 1.1 & 5.5.
enum RegistrationCategory {
  pravasiOdiaIndia('PRAVASI_ODIA_INDIA', 'cat_pravasi_india', false),
  pravasiOdiaOverseas('PRAVASI_ODIA_OVERSEAS', 'cat_pravasi_overseas', false),
  odiaAssociation('ODIA_ASSOCIATION', 'cat_association', true),
  jagannathTempleTrust('JAGANNATH_TEMPLE_TRUST', 'cat_temple_trust', true);

  const RegistrationCategory(this.code, this.labelKey, this.isOrganisation);

  final String code;
  final String labelKey;
  final bool isOrganisation;
}

/// Request payload for user / organisation registration (`POST /auth/register`).
class SignupRequestModel {
  const SignupRequestModel({
    required this.category,
    required this.name,
    required this.email,
    required this.mobile,
    required this.country,
    required this.city,
    required this.password,
  });

  final RegistrationCategory category;
  final String name;
  final String email;
  final String mobile;
  final String country;
  final String city;
  final String password;

  Map<String, dynamic> toJson() {
    return {
      'registrationCategory': category.code,
      'name': name.trim(),
      'email': email.trim(),
      'mobile': mobile.trim(),
      'country': country.trim(),
      'city': city.trim(),
      'password': password,
    };
  }
}
