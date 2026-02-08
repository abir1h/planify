import '../../../../core/services/api_service.dart';
import '../models/task_model.dart';
import '../models/discussion_model.dart';
import '../models/subtask_model.dart';

class TaskRepository {
  final Server _server;

  TaskRepository(this._server);

  Future<TaskListResponseModel> getTasksByModule(int moduleId) async {
    try {
      final response = await _server.getRequest(
        url: 'all-task-list/$moduleId',
        includeXRequestedWith: false,
      );

      if (response.status && response.data != null) {
        return TaskListResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': response.data,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  Future<DiscussionListResponseModel> getTaskDiscussions(int taskId) async {
    try {
      final response = await _server.getRequest(
        url: 'all-task-discussion/$taskId',
        includeXRequestedWith: false,
      );

      if (response.status && response.data != null) {
        return DiscussionListResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': response.data,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to fetch discussions: $e');
    }
  }

  Future<bool> postTaskDiscussion(int taskId, String message) async {
    try {
      final response = await _server.postRequestWithFormData(
        url: 'add-task-discussions',
        formData: {
          'task_id': taskId.toString(),
          'message': message,
        },
      );

      if (response.status) {
        return true;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to post discussion: $e');
    }
  }

  Future<SubtaskListResponseModel> getTaskSubtasks(int taskId) async {
    try {
      final response = await _server.getRequest(
        url: 'all-sub-task-list/$taskId',
        includeXRequestedWith: false,
      );

      if (response.status && response.data != null) {
        return SubtaskListResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': response.data,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to fetch subtasks: $e');
    }
  }
}
