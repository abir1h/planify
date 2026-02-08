class UserModel {
  final int id;
  final String name;
  final String email;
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

  UserModel({
    required this.id,
    required this.name,
    required this.email,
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

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      gender: json['gender'] as String?,
      employeeCode: json['employee_code'] as String?,
      profilePicture: json['profile_picture'] as String?,
      hrmId: json['hrm_id'] as String?,
      departmentId: json['department_id'] as int?,
      designationId: json['designation_id'] as int?,
      wing: json['wing'] as String?,
      address: json['address'] as String?,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.parse(json['email_verified_at'] as String)
          : null,
      userType: json['user_type'] as String?,
      isActive: json['is_active'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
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
}
