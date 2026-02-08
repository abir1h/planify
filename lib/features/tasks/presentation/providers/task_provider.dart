import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/api_service.dart';
import '../../data/models/task_model.dart';
import '../../data/models/discussion_model.dart';
import '../../data/models/subtask_model.dart';
import '../../data/repositories/task_repository.dart';
import '../../../projects/presentation/providers/project_provider.dart';

// Task Repository Provider
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final server = ref.watch(serverProvider);
  return TaskRepository(server);
});

// Task List State
class TaskListState {
  final List<TaskModel> tasks;
  final bool isLoading;
  final String? error;

  TaskListState({
    this.tasks = const [],
    this.isLoading = false,
    this.error,
  });

  TaskListState copyWith({
    List<TaskModel>? tasks,
    bool? isLoading,
    String? error,
  }) {
    return TaskListState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Task List Notifier
class TaskListNotifier extends StateNotifier<TaskListState> {
  final TaskRepository _repository;
  final int moduleId;

  TaskListNotifier(this._repository, this.moduleId)
      : super(TaskListState(isLoading: true)) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.getTasksByModule(moduleId);

      if (response.status) {
        state = state.copyWith(
          tasks: response.tasks,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: response.message,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    await loadTasks();
  }
}

// Task List Provider
final taskListProvider =
    StateNotifierProvider.family<TaskListNotifier, TaskListState, int>(
        (ref, moduleId) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskListNotifier(repository, moduleId);
});

// Discussion List State
class DiscussionListState {
  final List<DiscussionModel> discussions;
  final bool isLoading;
  final bool isPosting;
  final String? error;

  DiscussionListState({
    this.discussions = const [],
    this.isLoading = false,
    this.isPosting = false,
    this.error,
  });

  DiscussionListState copyWith({
    List<DiscussionModel>? discussions,
    bool? isLoading,
    bool? isPosting,
    String? error,
  }) {
    return DiscussionListState(
      discussions: discussions ?? this.discussions,
      isLoading: isLoading ?? this.isLoading,
      isPosting: isPosting ?? this.isPosting ?? false,
      error: error,
    );
  }
}

// Discussion List Notifier
class DiscussionListNotifier extends StateNotifier<DiscussionListState> {
  final TaskRepository _repository;
  final int taskId;

  DiscussionListNotifier(this._repository, this.taskId)
      : super(DiscussionListState(isLoading: true)) {
    loadDiscussions();
  }

  Future<void> loadDiscussions() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.getTaskDiscussions(taskId);

      if (response.status) {
        state = state.copyWith(
          discussions: response.discussions,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: response.message,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    await loadDiscussions();
  }

  Future<bool> postDiscussion(String message) async {
    state = state.copyWith(isPosting: true, error: null);

    try {
      final success = await _repository.postTaskDiscussion(taskId, message);

      if (success) {
        // Reload discussions after successful post
        await loadDiscussions();
        state = state.copyWith(isPosting: false);
        return true;
      } else {
        state = state.copyWith(
          isPosting: false,
          error: 'Failed to post discussion',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isPosting: false,
        error: e.toString(),
      );
      return false;
    }
  }
}

// Discussion List Provider
final discussionListProvider =
    StateNotifierProvider.family<DiscussionListNotifier, DiscussionListState, int>(
        (ref, taskId) {
  final repository = ref.watch(taskRepositoryProvider);
  return DiscussionListNotifier(repository, taskId);
});

// Subtask List State
class SubtaskListState {
  final List<SubtaskModel> subtasks;
  final bool isLoading;
  final String? error;

  SubtaskListState({
    this.subtasks = const [],
    this.isLoading = false,
    this.error,
  });

  SubtaskListState copyWith({
    List<SubtaskModel>? subtasks,
    bool? isLoading,
    String? error,
  }) {
    return SubtaskListState(
      subtasks: subtasks ?? this.subtasks,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Subtask List Notifier
class SubtaskListNotifier extends StateNotifier<SubtaskListState> {
  final TaskRepository _repository;
  final int taskId;

  SubtaskListNotifier(this._repository, this.taskId)
      : super(SubtaskListState(isLoading: true)) {
    loadSubtasks();
  }

  Future<void> loadSubtasks() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.getTaskSubtasks(taskId);

      if (response.status) {
        state = state.copyWith(
          subtasks: response.subtasks,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: response.message,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    await loadSubtasks();
  }
}

// Subtask List Provider
final subtaskListProvider =
    StateNotifierProvider.family<SubtaskListNotifier, SubtaskListState, int>(
        (ref, taskId) {
  final repository = ref.watch(taskRepositoryProvider);
  return SubtaskListNotifier(repository, taskId);
});
