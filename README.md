# Flutter Boilerplate 🚀

Production-ready Flutter starter template with Clean Architecture.

## Features

- 🔐 **Google Authentication** with Firebase
- 🎨 **Light/Dark/System Themes** with persistence
- 🌍 **Multi-language Support** (English & Spanish, easily extensible)
- 🧭 **GoRouter Navigation** with Auth Guards
- 🏗️ **Clean Architecture** (Domain → Data → Presentation)
- 📦 **BLoC State Management**
- 💉 **Dependency Injection** with GetIt
- 🔥 **Firestore User Storage**
- 🖼️ **Native Splash Screen**
- 🎨 **Material 3** with Google Fonts

## Architecture

```
lib/
├── app/                    # App widget
├── core/
│   ├── constants/          # App-wide constants
│   ├── di/                 # Dependency injection setup
│   ├── l10n/               # Localization (i18n)
│   ├── router/             # GoRouter configuration
│   ├── theme/              # App themes
│   └── utils/              # Shared utilities
└── features/
    ├── auth/               # Authentication feature
    │   ├── data/
    │   │   ├── datasources/
    │   │   ├── models/
    │   │   └── repositories/
    │   ├── domain/
    │   │   ├── entities/
    │   │   ├── repositories/
    │   │   └── usecases/
    │   └── presentation/
    │       ├── bloc/
    │       ├── pages/
    │       └── widgets/
    ├── home/               # Home feature
    ├── settings/           # Settings (theme, account)
    └── splash/             # Splash screen
```

## Backend Options

This boilerplate supports **both Firebase and Supabase**. Toggle in `lib/main.dart`:

```dart
const Backend activeBackend = Backend.supabase; // or Backend.firebase
```

## Setup

### 1. Clone & Install
```bash
git clone https://github.com/YOUR_USERNAME/flutter_boilerplate.git
cd flutter_boilerplate
flutter pub get
```

### 2a. Firebase Setup
1. Create a project at [Firebase Console](https://console.firebase.google.com)
2. Add an iOS app with your bundle ID
3. Download `GoogleService-Info.plist` → place in `ios/Runner/`
4. Add an Android app with your package name
5. Download `google-services.json` → place in `android/app/`
6. Enable **Google Sign-In** in Firebase Auth
7. Enable **Cloud Firestore**

### 2b. Supabase Setup (Recommended)
1. Create a project at [supabase.com](https://supabase.com)
2. Copy your **Project URL** and **anon key** → paste in `lib/main.dart`
3. Go to Authentication → Providers → Enable **Google**
4. Run the SQL migration in `supabase/migrations/001_create_users.sql`
5. Set up deep link: `io.supabase.flutterboilerplate://login-callback/`

### 3. iOS Configuration
Add to `ios/Runner/Info.plist`:
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>YOUR_REVERSED_CLIENT_ID</string>
    </array>
  </dict>
</array>
```

### 4. Generate Localizations
```bash
flutter gen-l10n
```

### 5. Generate Splash Screen
```bash
dart run flutter_native_splash:create
```

### 6. Run
```bash
flutter run
```

## Adding a New Feature

1. Create folder under `lib/features/your_feature/`
2. Follow the same structure: `data/`, `domain/`, `presentation/`
3. Register dependencies in `core/di/injection.dart`
4. Add route in `core/router/app_router.dart`

## Adding a New Language

1. Create `lib/core/l10n/arb/app_XX.arb` (copy from `app_en.arb`)
2. Translate the values
3. Run `flutter gen-l10n`
4. Add locale to `supportedLocales` in `app.dart`

## License

MIT
