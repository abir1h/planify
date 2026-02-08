import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/project_provider.dart';
import '../../../../shared/widgets/theme_toggle_button.dart';
import '../../../../shared/widgets/shimmer_loading.dart';
import '../widgets/project_overview_tab.dart';
import '../widgets/project_modules_tab.dart';

class ProjectDetailScreen extends ConsumerStatefulWidget {
  final String projectId;

  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  ConsumerState<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends ConsumerState<ProjectDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectId = int.tryParse(widget.projectId);
    
    if (projectId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Invalid project ID')),
      );
    }

    final projectDetailState = ref.watch(projectDetailProvider(projectId));

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/projects'),
        ),
        title: projectDetailState.isLoading
            ? const Text('Loading...')
            : Text(projectDetailState.project?.name ?? 'Project'),
        actions: const [
          ThemeToggleButton(),
          SizedBox(width: 8),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard), text: 'Overview'),
            Tab(icon: Icon(Icons.extension), text: 'Modules'),
          ],
        ),
      ),
      body: _buildBody(projectDetailState, projectId),
    );
  }

  Widget _buildBody(projectDetailState, int projectId) {
    if (projectDetailState.isLoading) {
      return ShimmerLoading(
        child: ProjectDetailShimmer(),
      );
    }

    if (projectDetailState.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading project',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                projectDetailState.error!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => ref.refresh(projectDetailProvider(projectId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (projectDetailState.project == null) {
      return const Center(child: Text('Project not found'));
    }

    return TabBarView(
      controller: _tabController,
      children: [
        ProjectOverviewTab(project: projectDetailState.project!),
        ProjectModulesTab(project: projectDetailState.project!),
      ],
    );
  }
}
