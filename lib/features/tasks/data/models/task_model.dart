import '../../../../core/models/user_session.dart';

class TaskModel {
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
  final TaskModule module;
  final TaskCreator creator;
  final List<TaskAssignment> assignments;
  final List<TaskDiscussion> discussions;
  final List<Subtask> subtasks;

  TaskModel({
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
    required this.module,
    required this.creator,
    this.assignments = const [],
    this.discussions = const [],
    this.subtasks = const [],
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      projectModuleId: json['project_module_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      deadline: DateTime.parse(json['deadline'] as String),
      isCompleted: json['is_completed'] as bool,
      completedAt: json['completed_at'] as String?,
      priority: json['priority'] as String,
      progress: json['progress'] as int,
      createdBy: json['created_by'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      module: TaskModule.fromJson(json['module'] as Map<String, dynamic>),
      creator: TaskCreator.fromJson(json['creator'] as Map<String, dynamic>),
      assignments: (json['assignments'] as List<dynamic>?)
              ?.map((item) => TaskAssignment.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      discussions: (json['discussions'] as List<dynamic>?)
              ?.map((item) => TaskDiscussion.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      subtasks: (json['subtasks'] as List<dynamic>?)
              ?.map((item) => Subtask.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class TaskModule {
  final int id;
  final int projectId;
  final String name;
  final String description;
  final int estimatedDays;
  final int createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String status;
  final int progress;
  final int isCompleted;
  final String? completedAt;

  TaskModule({
    required this.id,
    required this.projectId,
    required this.name,
    required this.description,
    required this.estimatedDays,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.progress,
    required this.isCompleted,
    this.completedAt,
  });

  factory TaskModule.fromJson(Map<String, dynamic> json) {
    return TaskModule(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      estimatedDays: json['estimated_days'] as int,
      createdBy: json['created_by'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      status: json['status'] as String,
      progress: json['progress'] as int,
      isCompleted: json['is_completed'] as int,
      completedAt: json['completed_at'] as String?,
    );
  }
}

class TaskCreator {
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

  TaskCreator({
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

  factory TaskCreator.fromJson(Map<String, dynamic> json) {
    return TaskCreator(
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

class TaskAssignment {
  final int id;
  final int taskId;
  final int userId;
  final String? instructions;
  final bool isPrimary;
  final DateTime assignedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final TaskUser user;

  TaskAssignment({
    required this.id,
    required this.taskId,
    required this.userId,
    this.instructions,
    required this.isPrimary,
    required this.assignedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory TaskAssignment.fromJson(Map<String, dynamic> json) {
    return TaskAssignment(
      id: json['id'] as int,
      taskId: json['task_id'] as int,
      userId: json['user_id'] as int,
      instructions: json['instructions'] as String?,
      isPrimary: json['is_primary'] as bool,
      assignedAt: DateTime.parse(json['assigned_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: TaskUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}

class TaskUser {
  final int id;
  final String name;
  final String email;
  final String? profilePicture;
  final String? userType;
  final String? phone;

  TaskUser({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
    this.userType,
    this.phone,
  });

  factory TaskUser.fromJson(Map<String, dynamic> json) {
    return TaskUser(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      profilePicture: json['profile_picture'] as String?,
      userType: json['user_type'] as String?,
      phone: json['phone'] as String?,
    );
  }
}

class TaskDiscussion {
  final int id;
  final int taskId;
  final int userId;
  final String message;
  final DateTime createdAt;
  final DateTime updatedAt;
  final TaskUser user;

  TaskDiscussion({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.message,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory TaskDiscussion.fromJson(Map<String, dynamic> json) {
    return TaskDiscussion(
      id: json['id'] as int,
      taskId: json['task_id'] as int,
      userId: json['user_id'] as int,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: TaskUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}

class Subtask {
  final int id;
  final int taskId;
  final String title;
  final String? description;
  final String status;
  final String priority;
  final bool isCompleted;
  final String? completedAt;
  final int createdBy;
  final int? updatedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final TaskUser creator;

  Subtask({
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
    required this.creator,
  });

  factory Subtask.fromJson(Map<String, dynamic> json) {
    return Subtask(
      id: json['id'] as int,
      taskId: json['task_id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      status: json['status'] as String,
      priority: json['priority'] as String,
      isCompleted: json['is_completed'] as bool,
      completedAt: json['completed_at'] as String?,
      createdBy: json['created_by'] as int,
      updatedBy: json['updated_by'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      creator: TaskUser.fromJson(json['creator'] as Map<String, dynamic>),
    );
  }
}

class TaskListResponseModel {
  final bool status;
  final String message;
  final List<TaskModel> tasks;

  TaskListResponseModel({
    required this.status,
    required this.message,
    this.tasks = const [],
  });

  factory TaskListResponseModel.fromJson(Map<String, dynamic> json) {
    return TaskListResponseModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      tasks: (json['data'] as List<dynamic>?)
              ?.map((item) => TaskModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
