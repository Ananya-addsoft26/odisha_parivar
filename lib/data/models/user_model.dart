/// Supported user roles defined in Odisha Paribar SRS Section 1.4 & 4.
enum UserRole {
  publicUser('PUBLIC_USER', 'Public User'),
  endUser('END_USER', 'Registered User'),
  departmentOfficial('DEPARTMENT_OFFICIAL', 'Department Official'),
  director('DIRECTOR', 'Director'),
  secretary('SECRETARY', 'Secretary'),
  cce('CCE', 'Call Centre Executive'),
  systemAdmin('SYSTEM_ADMIN', 'System Administrator');

  const UserRole(this.code, this.displayName);

  final String code;
  final String displayName;

  static UserRole fromCode(String? code) {
    return UserRole.values.firstWhere(
      (role) => role.code == code?.toUpperCase(),
      orElse: () => UserRole.endUser,
    );
  }
}

/// Authenticated user profile model aligned with SRS Section 7.3 & 8.1.
class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.mobile,
    this.registrationNo,
    this.registrationCategory,
    this.approvalStatus,
    this.location,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? mobile;
  final String? registrationNo;
  final String? registrationCategory;
  final String? approvalStatus;
  final String? location;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? 'Odisha Paribar Member').toString(),
      email: (json['email'] ?? '').toString(),
      role: UserRole.fromCode(json['role']?.toString()),
      mobile: json['mobile']?.toString(),
      registrationNo: json['registrationNo']?.toString(),
      registrationCategory: json['registrationCategory']?.toString(),
      approvalStatus: json['approvalStatus']?.toString(),
      location: json['location']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.code,
      if (mobile != null) 'mobile': mobile,
      if (registrationNo != null) 'registrationNo': registrationNo,
      if (registrationCategory != null)
        'registrationCategory': registrationCategory,
      if (approvalStatus != null) 'approvalStatus': approvalStatus,
      if (location != null) 'location': location,
    };
  }
}
