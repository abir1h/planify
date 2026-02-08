# Planify Architecture Documentation

## Overview

Planify is built using a **feature-first architecture** with **Riverpod** for state management. This structure promotes scalability, maintainability, and separation of concerns.

## Architecture Principles

### 1. Feature-First Structure
Each feature is self-contained with its own:
- Data models
- Repositories
- Providers (Riverpod)
- Screens
- Widgets

### 2. Separation of Concerns
- **Core**: Shared functionality (theme, routes, constants, utils)
- **Features**: Business logic and UI for specific features
- **Shared**: Reusable widgets and utilities

### 3. State Management
- **Riverpod**: Declarative state management
- **Providers**: Scoped to features where possible
- **AsyncValue**: Handles loading, error, and data states

## Folder Structure Explained

### `/core`
Core functionality used across the entire application.

#### `/core/constants`
- `app_constants.dart`: App-wide constants (keys, durations, spacing)

#### `/core/providers`
- `theme_provider.dart`: Theme mode management with persistence

#### `/core/routes`
- `app_router.dart`: GoRouter configuration for navigation

#### `/core/theme`
- `app_theme.dart`: Light and dark theme definitions

#### `/core/utils`
- `date_utils.dart`: Date formatting and manipulation utilities

### `/features`
Each feature module follows this structure:

```
feature_name/
├── data/
│   ├── models/          # Data models (immutable)
│   └── repositories/    # Data access layer
└── presentation/
    ├── providers/       # Riverpod providers
    ├── screens/         # Full-page views
    └── widgets/         # Feature-specific widgets
```

#### Current Features

**Projects** (`/features/projects`)
- Complete CRUD operations
- List and detail views
- Project management

**Tasks** (`/features/tasks`)
- Models defined
- Ready for implementation

**Discussions** (`/features/discussions`)
- Models defined
- Ready for implementation

### `/shared`
Reusable components across features.

#### `/shared/widgets`
- `theme_toggle_button.dart`: Theme switcher widget

## Data Flow

### Reading Data
```
Widget → ConsumerWidget → Provider → Repository → Data Source
```

### Writing Data
```
Widget → User Action → Provider Method → Repository → Data Source → Provider Update → UI Refresh
```

## State Management Patterns

### Provider Types Used

1. **StateNotifierProvider**: For complex state (projects list)
2. **Provider**: For simple dependencies (repositories)
3. **Provider.family**: For parameterized providers (single project by ID)

### Example: Projects Feature

```dart
// Repository Provider
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepository();
});

// Projects List Provider
final projectsProvider = StateNotifierProvider<ProjectsNotifier, AsyncValue<List<ProjectModel>>>((ref) {
  final repository = ref.watch(projectRepositoryProvider);
  return ProjectsNotifier(repository);
});

// Single Project Provider
final projectProvider = Provider.family<AsyncValue<ProjectModel?>, String>((ref, projectId) {
  final projectsAsync = ref.watch(projectsProvider);
  // ... extract project by ID
});
```

## Theming System

### Theme Modes
- **Light**: Bright, clean interface
- **Dark**: Dark interface for low-light environments
- **System**: Follows device preference

### Theme Persistence
Theme preference is saved to SharedPreferences and restored on app launch.

### Customization
All theme colors are defined in `core/theme/app_theme.dart`. Modify the color constants and theme getters to customize.

## Navigation

### Routing
Uses **GoRouter** for declarative routing:

```dart
// Route definition
GoRoute(
  path: '/projects/:id',
  name: 'project-detail',
  builder: (context, state) {
    final projectId = state.pathParameters['id']!;
    return ProjectDetailScreen(projectId: projectId);
  },
)
```

### Navigation Methods
- `context.go('/path')`: Navigate and replace current route
- `context.push('/path')`: Navigate and add to stack

## Data Persistence

### Current Implementation
- **SharedPreferences**: Used for local storage
- JSON serialization for complex objects

### Future Considerations
- Easy to swap with:
  - SQLite (sqflite)
  - Hive
  - Cloud Firestore
  - REST API

## Adding New Features

### Step-by-Step Guide

1. **Create Feature Folder**
   ```
   lib/features/new_feature/
   ├── data/
   │   ├── models/
   │   └── repositories/
   └── presentation/
       ├── providers/
       ├── screens/
       └── widgets/
   ```

2. **Define Models**
   - Create immutable model classes
   - Add `toJson()` and `fromJson()` methods

3. **Create Repository**
   - Implement data access methods
   - Handle CRUD operations

4. **Create Providers**
   - Define repository provider
   - Create state notifier for feature data
   - Add family providers if needed

5. **Build UI**
   - Create screens using `ConsumerWidget`
   - Build reusable widgets
   - Connect to providers

6. **Add Routes**
   - Register routes in `core/routes/app_router.dart`

## Best Practices

### 1. Immutable Models
Always use immutable models with `copyWith()` methods.

### 2. Error Handling
Use `AsyncValue` to handle loading, error, and data states gracefully.

### 3. Widget Composition
Break down complex widgets into smaller, reusable components.

### 4. Provider Scope
Keep providers scoped to features when possible. Only use global providers for truly shared state.

### 5. Type Safety
Use strong typing throughout. Avoid `dynamic` when possible.

## Performance Considerations

### 1. Provider Optimization
- Use `select()` to watch only specific parts of state
- Avoid unnecessary rebuilds

### 2. List Rendering
- Use `ListView.builder` for long lists
- Implement pagination for large datasets

### 3. Image Optimization
- Use appropriate image formats
- Implement caching strategies

## Testing Strategy

### Unit Tests
- Test models and repositories
- Test provider logic

### Widget Tests
- Test individual widgets
- Test screen layouts

### Integration Tests
- Test user flows
- Test navigation

## Future Architecture Enhancements

- [ ] Dependency Injection container
- [ ] Repository interfaces for testability
- [ ] Use cases/interactors layer
- [ ] Error handling service
- [ ] Analytics service
- [ ] Logging service
