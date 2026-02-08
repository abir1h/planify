class SubtaskModel {
  final int id;
  final int taskId;
  final String title;
  final String? description;
  final String status;
  final String priority;
  final bool isCompleted;
  final DateTime? completedAt;
  final int createdBy;
  final int? updatedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SubtaskTask? task;
  final SubtaskUser? creator;
  final SubtaskUser? updater;

  SubtaskModel({
    required this.id,
    required this.taskId,
    required this.title,
    this.description,
    required this.status,
    required this.priority,
    required this.isCompleted,
    this.completedAt,
    required this.createdBy,
    this.updatedBy,
    required this.createdAt,
    required this.updatedAt,
    this.task,
    this.creator,
    this.updater,
  });

  factory SubtaskModel.fromJson(Map<String, dynamic> json) {
    return SubtaskModel(
      id: json['id'] as int,
      taskId: json['task_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      status: json['status'] as String,
      priority: json['priority'] as String,
      isCompleted: json['is_completed'] as bool? ?? false,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      createdBy: json['created_by'] as int,
      updatedBy: json['updated_by'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      task: json['task'] != null
          ? SubtaskTask.fromJson(json['task'] as Map<String, dynamic>)
          : null,
      creator: json['creator'] != null
          ? SubtaskUser.fromJson(json['creator'] as Map<String, dynamic>)
          : null,
      updater: json['updater'] != null
          ? SubtaskUser.fromJson(json['updater'] as Map<String, dynamic>)
          : null,
    );
  }
}

class SubtaskTask {
  final int id;
  final int projectId;
  final int projectModuleId;
  final String title;
  final String description;
  final String status;
  final DateTime startDate;
  final DateTime deadline;
  final bool isCompleted;
  final String? completedAt;
  final String priority;
  final int progress;
  final int createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  SubtaskTask({
    required this.id,
    required this.projectId,
    required this.projectModuleId,
    required this.title,
    required this.description,
    required this.status,
    required this.startDate,
    required this.deadline,
    required this.isCompleted,
    this.completedAt,
    required this.priority,
    required this.progress,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubtaskTask.fromJson(Map<String, dynamic> json) {
    return SubtaskTask(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      projectModuleId: json['project_module_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      deadline: DateTime.parse(json['deadline'] as String),
      isCompleted: json['is_completed'] as bool? ?? false,
      completedAt: json['completed_at'] as String?,
      priority: json['priority'] as String,
      progress: json['progress'] as int? ?? 0,
      createdBy: json['created_by'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

class SubtaskUser {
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

  SubtaskUser({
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

  factory SubtaskUser.fromJson(Map<String, dynamic> json) {
    return SubtaskUser(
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
      isActive: json['is_active'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }
}

class SubtaskListResponseModel {
  final bool status;
  final String message;
  final List<SubtaskModel> subtasks;

  SubtaskListResponseModel({
    required this.status,
    required this.message,
    this.subtasks = const [],
  });

  factory SubtaskListResponseModel.fromJson(Map<String, dynamic> json) {
    return SubtaskListResponseModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      subtasks: (json['data'] as List<dynamic>?)
              ?.map((item) => SubtaskModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
