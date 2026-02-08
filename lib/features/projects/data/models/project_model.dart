import '../../../../core/models/user_session.dart';
import 'vendor_model.dart';
import 'project_type_model.dart';

class ProjectModel {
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

  ProjectModel({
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
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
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

    return ProjectModel(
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
    );
  }
}
