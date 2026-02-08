import '../../../../core/services/api_service.dart';
import '../models/project_list_response_model.dart';
import '../models/project_detail_model.dart';

class ProjectRepository {
  final Server _server;

  ProjectRepository(this._server);

  Future<ProjectListResponseModel> getProjects({int page = 1}) async {
    try {
      final response = await _server.getRequest(
        url: 'my-project-list',
        includeXRequestedWith: false,
      );

      if (response.status && response.data != null) {
        return ProjectListResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': response.data,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to fetch projects: $e');
    }
  }

  Future<ProjectDetailResponseModel> getProjectById(int projectId) async {
    try {
      final response = await _server.getRequest(
        url: 'project-details/$projectId',
        includeXRequestedWith: false,
      );

      if (response.status && response.data != null) {
        return ProjectDetailResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': response.data,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to fetch project: $e');
    }
  }
}
