class DiscussionModel {
  final int id;
  final int taskId;
  final int userId;
  final String message;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DiscussionUser user;

  DiscussionModel({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.message,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory DiscussionModel.fromJson(Map<String, dynamic> json) {
    return DiscussionModel(
      id: json['id'] as int,
      taskId: json['task_id'] as int,
      userId: json['user_id'] as int,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: DiscussionUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}

class DiscussionUser {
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
  final DateTime? createdAt;
  final DateTime? updatedAt;

  DiscussionUser({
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
    this.createdAt,
    this.updatedAt,
  });

  factory DiscussionUser.fromJson(Map<String, dynamic> json) {
    return DiscussionUser(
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
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }
}

class DiscussionListResponseModel {
  final bool status;
  final String message;
  final List<DiscussionModel> discussions;

  DiscussionListResponseModel({
    required this.status,
    required this.message,
    this.discussions = const [],
  });

  factory DiscussionListResponseModel.fromJson(Map<String, dynamic> json) {
    return DiscussionListResponseModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      discussions: (json['data'] as List<dynamic>?)
              ?.map((item) => DiscussionModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
