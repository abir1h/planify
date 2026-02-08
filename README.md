# Planify

A modern project management Flutter application built with Riverpod for state management, featuring dark/light mode theming and a scalable architecture.

## Features

- ✅ **Project Management**: Create, view, and manage multiple projects
- ✅ **Dark/Light Mode**: Beautiful theming with system preference support
- ✅ **Scalable Architecture**: Feature-based folder structure with Riverpod
- ✅ **Project Overview**: Detailed project information and statistics
- ✅ **Tasks & Discussions**: Ready-to-extend modules for task management and team discussions

## Project Structure

```
lib/
├── core/                    # Core functionality shared across the app
│   ├── constants/          # App-wide constants
│   ├── providers/          # Core providers (theme, etc.)
│   ├── routes/             # App routing configuration
│   ├── theme/              # Theme configuration (light/dark)
│   └── utils/              # Utility functions
│
├── features/               # Feature modules (feature-first architecture)
│   ├── projects/          # Projects feature
│   │   ├── data/
│   │   │   ├── models/    # Project data models
│   │   │   └── repositories/ # Data repositories
│   │   └── presentation/
│   │       ├── providers/  # Riverpod providers
│   │       ├── screens/    # Feature screens
│   │       └── widgets/    # Feature-specific widgets
│   │
│   ├── tasks/             # Tasks feature (ready to extend)
│   │   └── data/
│   │       └── models/     # Task data models
│   │
│   └── discussions/        # Discussions feature (ready to extend)
│       └── data/
│           └── models/     # Discussion data models
│
└── shared/                 # Shared widgets and utilities
    └── widgets/           # Reusable widgets
```

## Architecture

### State Management
- **Riverpod**: Used for state management throughout the app
- **Feature-based Providers**: Each feature has its own providers
- **Theme Provider**: Centralized theme management with persistence

### Data Layer
- **Models**: Immutable data models with JSON serialization
- **Repositories**: Data access layer (currently using SharedPreferences for local storage)
- **Future-ready**: Easy to swap with API-based repositories

### Presentation Layer
- **Screens**: Full-page views
- **Widgets**: Reusable UI components
- **Providers**: Riverpod providers for state management

## Getting Started

### Prerequisites
- Flutter SDK (3.10.7 or higher)
- Dart SDK

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Theme System

The app supports three theme modes:
- **Light Mode**: Clean, bright interface
- **Dark Mode**: Easy-on-the-eyes dark interface
- **System Mode**: Follows device theme preference

Theme preference is persisted using SharedPreferences.

## Features Overview

### Projects
- Create new projects with name and description
- View all projects in a list
- Navigate to project details
- Project status management (active, archived, completed)

### Project Details
Each project has three main sections:
1. **Overview**: Project information and quick stats
2. **Tasks**: Task management (ready to extend)
3. **Discussions**: Team discussions (ready to extend)

## Dependencies

### Core
- `flutter_riverpod`: State management
- `go_router`: Navigation and routing
- `shared_preferences`: Local data persistence
- `uuid`: Unique ID generation
- `intl`: Date and time formatting

## Development

### Adding New Features

1. Create a new folder under `features/`
2. Follow the structure: `data/` and `presentation/`
3. Add models, repositories, providers, screens, and widgets
4. Register routes in `core/routes/app_router.dart`

### Theming

Theme colors are defined in `core/theme/app_theme.dart`. To customize:
- Modify color constants
- Update `lightTheme` and `darkTheme` getters
- The theme will automatically apply throughout the app

## Future Enhancements

- [ ] Task management with CRUD operations
- [ ] Discussion board with comments
- [ ] User authentication
- [ ] Cloud sync
- [ ] File attachments
- [ ] Notifications
- [ ] Search functionality
- [ ] Project templates

## License

This project is private and not published.
