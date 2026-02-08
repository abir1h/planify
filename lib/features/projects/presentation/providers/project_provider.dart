import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/api_service.dart';
import '../../data/models/project_model.dart';
import '../../data/models/project_list_response_model.dart';
import '../../data/models/project_detail_model.dart';
import '../../data/repositories/project_repository.dart';

// Server Provider
final serverProvider = Provider<Server>((ref) {
  return Server.instance;
});

// Project Repository Provider
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  final server = ref.watch(serverProvider);
  return ProjectRepository(server);
});

// Projects State
class ProjectsState {
  final List<ProjectModel> projects;
  final bool isLoading;
  final String? error;

  ProjectsState({
    this.projects = const [],
    this.isLoading = false,
    this.error,
  });

  ProjectsState copyWith({
    List<ProjectModel>? projects,
    bool? isLoading,
    String? error,
  }) {
    return ProjectsState(
      projects: projects ?? this.projects,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Projects Notifier
class ProjectsNotifier extends StateNotifier<ProjectsState> {
  final ProjectRepository _repository;

  ProjectsNotifier(this._repository) : super(ProjectsState()) {
    loadProjects();
  }

  Future<void> loadProjects() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.getProjects();

      if (response.status && response.projects != null) {
        state = state.copyWith(
          projects: response.projects!,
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
    await loadProjects();
  }
}

// Projects Provider
final projectsProvider =
    StateNotifierProvider<ProjectsNotifier, ProjectsState>((ref) {
  final repository = ref.watch(projectRepositoryProvider);
  return ProjectsNotifier(repository);
});

// Single Project Provider (from list)
final projectProvider =
    Provider.family<ProjectModel?, int>((ref, projectId) {
  final projectsState = ref.watch(projectsProvider);
  try {
    return projectsState.projects.firstWhere(
      (p) => p.id == projectId,
    );
  } catch (e) {
    return null;
  }
});

// Project Detail State
class ProjectDetailState {
  final ProjectDetailModel? project;
  final bool isLoading;
  final String? error;

  ProjectDetailState({
    this.project,
    this.isLoading = false,
    this.error,
  });

  ProjectDetailState copyWith({
    ProjectDetailModel? project,
    bool? isLoading,
    String? error,
  }) {
    return ProjectDetailState(
      project: project ?? this.project,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Project Detail Notifier
class ProjectDetailNotifier extends StateNotifier<ProjectDetailState> {
  final ProjectRepository _repository;
  final int projectId;

  ProjectDetailNotifier(this._repository, this.projectId)
      : super(ProjectDetailState(isLoading: true)) {
    loadProjectDetail();
  }

  Future<void> loadProjectDetail() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.getProjectById(projectId);

      if (response.status && response.data != null) {
        state = state.copyWith(
          project: response.data,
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
    await loadProjectDetail();
  }
}

// Project Detail Provider
final projectDetailProvider =
    StateNotifierProvider.family<ProjectDetailNotifier, ProjectDetailState, int>(
        (ref, projectId) {
  final repository = ref.watch(projectRepositoryProvider);
  return ProjectDetailNotifier(repository, projectId);
});
