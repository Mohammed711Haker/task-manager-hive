# Task Manager (Flutter)

A task-management app with a dashboard, statistics and dark mode. Tasks are stored on the device with Hive, so they stay after the app is closed. The interface is in Arabic.

> **Status:** working app built while learning Flutter. The settings screen is a placeholder and there is no cloud sync or accounts.

## Features

- **Dashboard**: list of tasks with quick statistics and filter chips (all / completed / not completed)
- **Add and edit tasks**: title, description, due date and priority (High, Medium, Low)
- **Complete or delete** a task directly from its card
- **Statistics screen** with a pie chart (fl_chart)
- **Profile screen** with task counters
- **Light and dark theme** switch (Provider)
- **Local storage** with Hive (`TaskModel` with a generated adapter)

## Tech stack

Flutter, Dart, [`hive`](https://pub.dev/packages/hive) / `hive_flutter`, [`provider`](https://pub.dev/packages/provider), [`fl_chart`](https://pub.dev/packages/fl_chart)

## Project structure

```
lib/
  main.dart                    app start, Hive setup, theme provider
  models/task_model.dart       Hive model (+ generated task_model.g.dart)
  core/theme/theme_provider.dart
  screens/
    main_navigation_screen.dart   bottom navigation
    dashboard_screen.dart
    add_task_screen.dart
    stats_screen.dart
    profile_screen.dart
    settings_screen.dart
assets/profile.png             placeholder avatar
```

## Run

Platform folders (android, ios, ...) are not in the repo. Generate them once with `flutter create .`; it keeps the existing `lib/` and `pubspec.yaml`.

```bash
flutter pub get
flutter run
```

If you change `task_model.dart`, regenerate the adapter:

```bash
dart run build_runner build --delete-conflicting-outputs
```
