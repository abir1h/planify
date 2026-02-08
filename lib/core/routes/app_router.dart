import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/projects/presentation/screens/project_list_screen.dart';
import '../../features/projects/presentation/screens/project_detail_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/tasks/presentation/screens/task_list_screen.dart';
import '../screens/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/projects',
      name: 'projects',
      builder: (context, state) => const ProjectListScreen(),
    ),
    GoRoute(
      path: '/projects/:id',
      name: 'project-detail',
      builder: (context, state) {
        final projectId = state.pathParameters['id']!;
        return ProjectDetailScreen(projectId: projectId);
      },
      routes: [
        GoRoute(
          path: 'modules/:moduleId/tasks',
          name: 'task-list',
          builder: (context, state) {
            final projectId = state.pathParameters['id']!;
            final moduleId = state.pathParameters['moduleId']!;
            return TaskListScreen(
              projectId: projectId,
              moduleId: moduleId,
            );
          },
        ),
      ],
    ),
  ],
);
