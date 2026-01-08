# ToDo App - Clean Architecture

Flutter ToDo application with folders, tasks (with drag & drop), calendar events, and notes. Built with Clean Architecture, BLoC state management, Isar database, and GoRouter.

## 🚀 Features

- **📁 Folders**: Organize tasks into custom colored folders
- **✅ Task Management**:
    - Three-column board (To Do, Doing, Done)
    - Drag & drop tasks between columns
    - Add, edit, delete tasks
    - Set due dates
    - Add descriptions
- **📅 Calendar**: Schedule events with notifications (Coming Soon)
- **📝 Notes**: Quick sticky notes with pinning (Coming Soon)
- **🔔 Notifications**: Daily reminders at 6 AM
- **🎨 Clean UI**: Minimalist Notion-inspired design
- **📱 Responsive**: Works on mobile, tablet, and desktop

## 🏗️ Architecture

```
lib/
├── core/
│   ├── constants/        # App colors, themes
│   ├── database/         # Isar collections & service
│   ├── di/              # Dependency injection
│   ├── router/          # GoRouter configuration
│   ├── services/        # Notification service
│   └── theme/           # App themes
├── features/
│   ├── folders/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       └── widgets/
│   ├── tasks/           # Same structure
│   ├── calendar/        # Same structure
│   └── notes/           # Same structure
└── main.dart
```

## 📦 Tech Stack

| Component | Technology |
|-----------|-----------|
| State Management | flutter_bloc |
| Routing | go_router |
| Database | Isar (NoSQL) |
| Notifications | flutter_local_notifications |
| Calendar | table_calendar |
| Animations | flutter_animate |
| Fonts | google_fonts |
| DI | get_it |

## 🛠️ Setup Instructions

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Isar Files

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Run the App

```bash
flutter run
```

## 📱 Platform-Specific Setup

### Android

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
```

### iOS

Add to `ios/Runner/Info.plist`:

```xml
<key>NSUserNotificationsUsageDescription</key>
<string>We need notification permission for daily reminders</string>
```

## 🔥 Firebase Integration (Future)

The architecture is ready for Firebase integration:

1. Add Firebase packages to `pubspec.yaml`
2. Create `RemoteDataSource` implementations
3. Update repositories to sync with Firebase
4. Add authentication feature

## 🎨 Customization

### Colors

Edit `lib/core/constants/app_colors.dart`:

```dart
static const Color gray900 = Color(0xFF212121);
static const List<Color> folderColors = [...];
```

### Theme

Edit `lib/core/theme/app_theme.dart`:

```dart
static ThemeData get lightTheme { ... }
static ThemeData get darkTheme { ... }
```

## 🐛 Troubleshooting

### Isar Build Issues

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Notification Not Working

1. Check permissions in device settings
2. Ensure notification service is initialized in `main.dart`
3. Test on physical device (emulator may have issues)

## 📝 TODO

- [ ] Implement full Calendar feature with events
- [ ] Implement Notes feature with grid layout
- [ ] Add search functionality
- [ ] Add task filters (by date, status)
- [ ] Add task priorities (high, medium, low)
- [ ] Add tags for tasks
- [ ] Implement dark mode toggle
- [ ] Add data export/import
- [ ] Integrate Firebase for sync

## 🤝 Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ using Flutter & Clean Architecture