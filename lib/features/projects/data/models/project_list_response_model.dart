import 'project_model.dart';

class ProjectListResponseModel {
  final bool status;
  final String message;
  final List<ProjectModel>? projects;

  ProjectListResponseModel({
    required this.status,
    required this.message,
    this.projects,
  });

  factory ProjectListResponseModel.fromJson(Map<String, dynamic> json) {
    return ProjectListResponseModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      projects: json['data'] != null
          ? (json['data'] as List<dynamic>)
              .map((item) => ProjectModel.fromJson(item as Map<String, dynamic>))
              .toList()
          : null,
    );
  }
}

// Keep the old paginated model for backward compatibility if needed
class ProjectListData {
  final int currentPage;
  final List<ProjectModel> projects;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<PaginationLink> links;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  ProjectListData({
    required this.currentPage,
    required this.projects,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory ProjectListData.fromJson(Map<String, dynamic> json) {
    return ProjectListData(
      currentPage: json['current_page'] as int,
      projects: (json['data'] as List<dynamic>)
          .map((item) => ProjectModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      firstPageUrl: json['first_page_url'] as String,
      from: json['from'] as int,
      lastPage: json['last_page'] as int,
      lastPageUrl: json['last_page_url'] as String,
      links: (json['links'] as List<dynamic>)
          .map((item) => PaginationLink.fromJson(item as Map<String, dynamic>))
          .toList(),
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String,
      perPage: json['per_page'] as int,
      prevPageUrl: json['prev_page_url'] as String?,
      to: json['to'] as int,
      total: json['total'] as int,
    );
  }
}

class PaginationLink {
  final String? url;
  final String label;
  final int? page;
  final bool active;

  PaginationLink({
    this.url,
    required this.label,
    this.page,
    required this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) {
    return PaginationLink(
      url: json['url'] as String?,
      label: json['label'] as String,
      page: json['page'] as int?,
      active: json['active'] as bool,
    );
  }
}
