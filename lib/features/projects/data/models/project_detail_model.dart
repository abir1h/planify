import '../../../../core/models/user_session.dart';
import 'vendor_model.dart';
import 'project_type_model.dart';

class ProjectDetailModel {
  final int id;
  final String name;
  final String description;
  final int vendorId;
  final String priority;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime? onholdPostponedDate;
  final int progress;
  final int projectTypeId;
  final UserSession createdBy;
  final String status;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  final VendorModel vendor;
  final ProjectTypeModel projectType;
  final List<ProjectModule> projectModules;
  final List<ProjectPlanning> projectPlanning;
  final List<ProjectHistory> histories;
  final List<ProjectManpower> projectManpower;

  ProjectDetailModel({
    required this.id,
    required this.name,
    required this.description,
    required this.vendorId,
    required this.priority,
    required this.startDate,
    required this.endDate,
    this.onholdPostponedDate,
    required this.progress,
    required this.projectTypeId,
    required this.createdBy,
    required this.status,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
    required this.vendor,
    required this.projectType,
    this.projectModules = const [],
    this.projectPlanning = const [],
    this.histories = const [],
    this.projectManpower = const [],
  });

  factory ProjectDetailModel.fromJson(Map<String, dynamic> json) {
    // Convert created_by to UserSession format
    final createdByJson = json['created_by'] as Map<String, dynamic>;
    final createdBy = UserSession(
      accessToken: '',
      userId: createdByJson['id'] as int,
      email: createdByJson['email'] as String,
      name: createdByJson['name'] as String,
      phone: createdByJson['phone'] as String?,
      gender: createdByJson['gender'] as String?,
      employeeCode: createdByJson['employee_code'] as String?,
      profilePicture: createdByJson['profile_picture'] as String?,
      hrmId: createdByJson['hrm_id'] as String?,
      departmentId: createdByJson['department_id'] as int?,
      designationId: createdByJson['designation_id'] as int?,
      wing: createdByJson['wing'] as String?,
      address: createdByJson['address'] as String?,
      emailVerifiedAt: createdByJson['email_verified_at'] != null
          ? DateTime.parse(createdByJson['email_verified_at'] as String)
          : null,
      userType: createdByJson['user_type'] as String?,
      isActive: createdByJson['is_active'] as bool,
      createdAt: createdByJson['created_at'] != null
          ? DateTime.parse(createdByJson['created_at'] as String)
          : DateTime.now(),
      updatedAt: createdByJson['updated_at'] != null
          ? DateTime.parse(createdByJson['updated_at'] as String)
          : DateTime.now(),
    );

    return ProjectDetailModel(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      vendorId: json['vendor_id'] as int,
      priority: json['priority'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      onholdPostponedDate: json['onhold_postponed_date'] != null
          ? DateTime.parse(json['onhold_postponed_date'] as String)
          : null,
      progress: json['progress'] as int,
      projectTypeId: json['project_type_id'] as int,
      createdBy: createdBy,
      status: json['status'] as String,
      isArchived: json['is_archived'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      vendor: VendorModel.fromJson(json['vendor'] as Map<String, dynamic>),
      projectType: ProjectTypeModel.fromJson(
          json['project_type'] as Map<String, dynamic>),
      projectModules: (json['project_modules'] as List<dynamic>?)
              ?.map((item) => ProjectModule.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      projectPlanning: (json['project_planning'] as List<dynamic>?)
              ?.map((item) =>
                  ProjectPlanning.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      histories: (json['histories'] as List<dynamic>?)
              ?.map((item) => ProjectHistory.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      projectManpower: (json['project_manpower'] as List<dynamic>?)
              ?.map((item) =>
                  ProjectManpower.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class ProjectModule {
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

  ProjectModule({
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

  factory ProjectModule.fromJson(Map<String, dynamic> json) {
    return ProjectModule(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      estimatedDays: json['estimated_days'] as int,
      createdBy: json['created_by'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      status: json['status'] as String,
      progress: json['progress'] as int? ?? 0,
      isCompleted: json['is_completed'] as int,
      completedAt: json['completed_at'] as String?,
    );
  }
}

class ProjectPlanning {
  final int id;
  final int projectId;
  final int planningTypeId;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final int durationDays;
  final bool excludeWeekends;
  final bool excludeHolidays;
  final int progress;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final PlanningType planningType;

  ProjectPlanning({
    required this.id,
    required this.projectId,
    required this.planningTypeId,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.durationDays,
    required this.excludeWeekends,
    required this.excludeHolidays,
    required this.progress,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.planningType,
  });

  factory ProjectPlanning.fromJson(Map<String, dynamic> json) {
    return ProjectPlanning(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      planningTypeId: json['planning_type_id'] as int,
      description: json['description'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      durationDays: json['duration_days'] as int,
      excludeWeekends: json['exclude_weekends'] as bool,
      excludeHolidays: json['exclude_holidays'] as bool,
      progress: json['progress'] as int,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      planningType: PlanningType.fromJson(
          json['planning_type'] as Map<String, dynamic>),
    );
  }
}

class PlanningType {
  final int id;
  final String name;
  final String description;

  PlanningType({
    required this.id,
    required this.name,
    required this.description,
  });

  factory PlanningType.fromJson(Map<String, dynamic> json) {
    return PlanningType(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
    );
  }
}

class ProjectHistory {
  final int id;
  final int projectId;
  final String field;
  final String? oldValue;
  final String? newValue;
  final int updatedBy;
  final String remarks;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProjectHistory({
    required this.id,
    required this.projectId,
    required this.field,
    this.oldValue,
    this.newValue,
    required this.updatedBy,
    required this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectHistory.fromJson(Map<String, dynamic> json) {
    return ProjectHistory(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      field: json['field'] as String,
      oldValue: json['old_value'] as String?,
      newValue: json['new_value'] as String?,
      updatedBy: json['updated_by'] as int,
      remarks: json['remarks'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

class ProjectManpower {
  final int id;
  final int projectId;
  final int userId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ManpowerUser user;

  ProjectManpower({
    required this.id,
    required this.projectId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory ProjectManpower.fromJson(Map<String, dynamic> json) {
    return ProjectManpower(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      userId: json['user_id'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: ManpowerUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}

class ManpowerUser {
  final int id;
  final String name;
  final String email;
  final String? profilePicture;
  final String? userType;
  final String? phone;

  ManpowerUser({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
    this.userType,
    this.phone,
  });

  factory ManpowerUser.fromJson(Map<String, dynamic> json) {
    return ManpowerUser(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      profilePicture: json['profile_picture'] as String?,
      userType: json['user_type'] as String?,
      phone: json['phone'] as String?,
    );
  }
}

class ProjectDetailResponseModel {
  final bool status;
  final String message;
  final ProjectDetailModel? data;

  ProjectDetailResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory ProjectDetailResponseModel.fromJson(Map<String, dynamic> json) {
    return ProjectDetailResponseModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'] != null
          ? ProjectDetailModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}
