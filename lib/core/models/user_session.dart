import 'dart:convert';

class UserSession {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final String issued;
  final String expires;
  final int userId;
  final String email;
  final String name;
  final String? phone;
  final String? gender;
  final String? employeeCode;
  final String? profilePicture;
  final String? hrmId;
  final int? departmentId;
  final int? designationId;
  final String? wing;
  final String? address;
  final DateTime? emailVerifiedAt;
  final String? userType;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserSession({
    required this.accessToken,
    this.refreshToken = '',
    this.tokenType = 'Bearer',
    this.issued = '',
    this.expires = '',
    required this.userId,
    required this.email,
    required this.name,
    this.phone,
    this.gender,
    this.employeeCode,
    this.profilePicture,
    this.hrmId,
    this.departmentId,
    this.designationId,
    this.wing,
    this.address,
    this.emailVerifiedAt,
    this.userType,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserSession.empty() => UserSession(
        accessToken: '',
        userId: 0,
        email: '',
        name: '',
        isActive: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

  factory UserSession.fromJson(Map<String, dynamic> json) {
    return UserSession(
      accessToken: json['access_token'] ?? json['token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      tokenType: json['token_type'] ?? 'Bearer',
      issued: json['issued'] ?? '',
      expires: json['expires'] ?? '',
      userId: json['user_id'] ?? json['id'] ?? 0,
      email: json['email'] ?? json['Email'] ?? '',
      name: json['name'] ?? json['Name'] ?? '',
      phone: json['phone'] ?? json['Phone'] ?? '',
      gender: json['gender'] ?? json['Gender'] ?? '',
      employeeCode: json['employee_code'] ?? json['EmployeeCode'] ?? '',
      profilePicture: json['profile_picture'] ?? json['ImagePath'] ?? '',
      hrmId: json['hrm_id'] ?? json['HrmId'] ?? '',
      departmentId: json['department_id'] ?? json['DepartmentId'],
      designationId: json['designation_id'] ?? json['DesignationId'],
      wing: json['wing'] ?? json['Wing'] ?? '',
      address: json['address'] ?? json['Address'] ?? '',
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.parse(json['email_verified_at'] as String)
          : null,
      userType: json['user_type'] ?? json['UserType'] ?? '',
      isActive: json['is_active'] ?? json['IsActive'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'token_type': tokenType,
      'issued': issued,
      'expires': expires,
      'user_id': userId,
      'email': email,
      'name': name,
      'phone': phone,
      'gender': gender,
      'employee_code': employeeCode,
      'profile_picture': profilePicture,
      'hrm_id': hrmId,
      'department_id': departmentId,
      'designation_id': designationId,
      'wing': wing,
      'address': address,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'user_type': userType,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  bool get isEmpty => accessToken.isEmpty;

  bool get isAuthenticated => accessToken.isNotEmpty && userId > 0;
}
