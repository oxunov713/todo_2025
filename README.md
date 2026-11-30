# Todo 2025

A task board for personal use. Tasks live in coloured folders, and each folder is a three-column board (To do, Doing, Done) that you drag cards across. Everything is stored on the device.

## Features

- Folders with their own colour
- Kanban board per folder with drag and drop between columns
- Add, edit and delete tasks, with due dates and descriptions
- Light and dark theme, works on phone, tablet and desktop

Next up: a dashboard with today's tasks and a morning reminder (the notification setup is already in `core/`).

## Stack

| | |
|---|---|
| State | flutter_bloc |
| Storage | Isar |
| Navigation | go_router |
| DI | get_it |
| Other | flutter_animate, google_fonts |

## Architecture

Clean Architecture split by feature. Each feature has its own data, domain and presentation layers, so the UI never talks to Isar directly.

```
lib/
  core/        database, DI, router, notifications, theme
  features/
    dashboard/   (in progress)
    folder/
    tasks/       data / domain / presentation
    drawer/
```

## Running

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # Isar schemas
flutter run
```
