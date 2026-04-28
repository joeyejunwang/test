# Flutter Demo Application

A comprehensive Flutter demo application showcasing modern mobile development practices with a beautiful Task Manager app.

## Features

- **Task Management**: Create, update, delete, and complete tasks
- **Priority System**: Assign low, medium, or high priority to tasks
- **Status Tracking**: Track tasks as pending, in progress, or completed
- **Tags System**: Organize tasks with custom tags
- **Due Dates**: Set and track due dates for tasks
- **Filtering**: Filter tasks by status (all, pending, in progress, completed)
- **Progress Tracking**: Visual progress bar showing task completion
- **Statistics Dashboard**: Real-time stats showing task counts
- **Local Storage**: Persistent data storage using SharedPreferences
- **Dark/Light Mode**: Automatic theme switching based on system settings
- **Smooth Animations**: Beautiful transitions and micro-interactions
- **Material Design 3**: Modern UI following Material Design guidelines

## Technology Stack

- **Flutter 3.41.6**: Cross-platform UI toolkit
- **Dart 3.11.4**: Programming language
- **Provider 6.1.1**: State management
- **SharedPreferences 2.2.2**: Local data persistence
- **UUID 4.2.2**: Unique ID generation
- **Material Design 3**: UI design system

## Project Structure

```
lib/
├── main.dart                      # App entry point and routing
├── theme/
│   └── app_theme.dart            # Theme configuration (light/dark)
├── models/
│   └── task_model.dart           # Task data model
├── providers/
│   └── task_provider.dart        # State management with Provider
├── screens/
│   ├── home_screen.dart          # Main task list screen
│   └── task_form_screen.dart     # Add/Edit task form
└── widgets/
    ├── task_card.dart            # Task list item widget
    ├── filter_chips.dart         # Filter buttons widget
    ├── empty_state.dart          # Empty list placeholder
    └── stats_header.dart         # Statistics dashboard header
```

## Architecture

This app demonstrates **Clean Architecture** with proper separation of concerns:

### 1. Presentation Layer
- **Screens**: `HomeScreen`, `TaskFormScreen` - UI screens
- **Widgets**: `TaskCard`, `FilterChips`, `EmptyState`, `StatsHeader` - Reusable UI components

### 2. Business Logic Layer
- **Providers**: `TaskProvider` - Manages application state and business logic
  - CRUD operations for tasks
  - Filtering logic
  - Statistics calculations
  - Data persistence

### 3. Data Layer
- **Models**: `TaskModel` - Data structures
- **Theme**: `AppTheme` - Visual styling
- **External**: SharedPreferences for local storage

## Key Concepts Demonstrated

### State Management (Provider)
```dart
// ChangeNotifierProvider for reactive state
// Consumer widgets for efficient rebuilds
// notifyListeners() for state updates
```

### Navigation
```dart
// Named routes in MaterialApp
// Navigator.pushNamed() for navigation
// Arguments passing between screens
```

### Forms & Validation
```dart
// Form widget with GlobalKey
// TextFormField with validation
// Controller management
```

### Animations
```dart
// AnimationController and Tween
// FadeTransition, SlideTransition
// AnimatedContainer for micro-interactions
```

### Responsive Design
```dart
// SafeArea for system UI
// MediaQuery for screen size
// LayoutBuilder for constraints
```

### Local Storage
```dart
// SharedPreferences for persistence
// JSON encoding/decoding
// Async operations with await
```

## Getting Started

### Prerequisites

Before running this project, ensure you have:

1. **Flutter SDK 3.0 or higher**
   ```bash
   flutter --version
   ```

2. **Dart SDK 3.0 or higher**
   ```bash
   dart --version
   ```

3. **A code editor** (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Navigate to the project directory:**
   ```bash
   cd path/to/flutter_demo
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   - For debug mode:
     ```bash
     flutter run
     ```
   - For release mode:
     ```bash
     flutter run --release
     ```

### Building for Production

**Android:**
```bash
flutter build apk --release
```
APK will be in `build/app/outputs/flutter-apk/app-release.apk`

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web
```

## Usage Guide

### Creating a Task
1. Tap the "Add Task" floating action button
2. Enter a task title (required)
3. Optionally add a description
4. Select priority (Low/Medium/High)
5. Set a due date (optional)
6. Add tags (optional)
7. Tap "Create Task"

### Managing Tasks
- **Complete a task**: Tap the circular checkbox on the left
- **Edit a task**: Tap anywhere on the task card
- **Delete a task**: Tap the delete icon on the right
- **Change status**: Tap the status icon below the task

### Filtering Tasks
Use the filter chips at the top:
- **All**: Show all tasks
- **Pending**: Show tasks that haven't been started
- **In Progress**: Show tasks currently being worked on
- **Completed**: Show finished tasks

## Customization

### Changing the Color Scheme

Edit `lib/theme/app_theme.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.deepPurple,  // Change this to any color
  brightness: Brightness.light,
),
```

### Modifying the Theme

The theme is fully customizable in `app_theme.dart`:
- AppBar styling
- Card appearance
- Input decoration
- Button themes
- Animation durations

### Extending the App

To add new features:

1. **New Task Fields**: Update `task_model.dart`
2. **New Screens**: Add to `screens/` directory
3. **New Widgets**: Add to `widgets/` directory
4. **New Providers**: Add to `providers/` directory
5. **Update Navigation**: Modify routes in `main.dart`

## Testing

Run tests with:
```bash
flutter test
```

## Performance Considerations

- Uses `const` constructors where possible
- Efficient list rendering with `SliverList`
- Minimal widget rebuilds with `Consumer`
- Lazy loading of data from storage

## Browser/Mobile Compatibility

This app is fully responsive and works on:
- 📱 Android phones and tablets
- 🍎 iOS devices
- 🌐 Web browsers
- 💻 Desktop (Windows, macOS, Linux)

## Learning Outcomes

By studying this app, you'll learn:

1. ✅ Flutter project structure and organization
2. ✅ State management with Provider pattern
3. ✅ Clean Architecture principles
4. ✅ Navigation and routing
5. ✅ Form handling and validation
6. ✅ Local data persistence
7. ✅ Material Design 3 components
8. ✅ Animations and transitions
9. ✅ Responsive design techniques
10. ✅ Dark/Light theme support

## License

This project is open-source and available for learning and educational purposes.

## Contributing

Feel free to enhance this demo with:
- Unit tests
- Integration tests
- Additional features
- UI improvements
- Performance optimizations

---

**Built with Flutter** ❤️

For more information about Flutter, visit [flutter.dev](https://flutter.dev)
