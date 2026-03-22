# Flutter Boilerplate 🚀

Production-ready Flutter starter template with Clean Architecture and Supabase.

## Features

- 🔐 **Google Authentication** with Supabase
- 🎨 **Light/Dark/System Themes** with persistence
- 🌍 **Multi-language Support** (English & Spanish, easily extensible)
- 🧭 **GoRouter Navigation** with Auth Guards
- 🏗️ **Clean Architecture** (Domain → Data → Presentation)
- 📦 **BLoC State Management**
- 💉 **Dependency Injection** with GetIt
- 🗄️ **Supabase** (Auth + Database + Row Level Security)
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

## Setup

### 1. Clone & Install
```bash
git clone https://github.com/YOUR_USERNAME/flutter_boilerplate.git
cd flutter_boilerplate
flutter pub get
```

### 2. Supabase Setup
1. Create a project at [supabase.com](https://supabase.com)
2. Copy **Project URL** and **anon key** → paste in `lib/main.dart`
3. Go to Authentication → Providers → Enable **Google**
   - Add your Google OAuth Client ID and Secret
4. Run the SQL migration in SQL Editor:
   ```sql
   -- Copy contents of supabase/migrations/001_create_users.sql
   ```
5. Configure deep link redirect URL in Supabase dashboard:
   `io.supabase.flutterboilerplate://login-callback/`

### 3. iOS Configuration
Add to `ios/Runner/Info.plist`:
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>io.supabase.flutterboilerplate</string>
    </array>
  </dict>
</array>
```

### 4. Android Configuration
Add to `android/app/src/main/AndroidManifest.xml` inside `<activity>`:
```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW" />
  <category android:name="android.intent.category.DEFAULT" />
  <category android:name="android.intent.category.BROWSABLE" />
  <data android:scheme="io.supabase.flutterboilerplate" android:host="login-callback" />
</intent-filter>
```

### 5. Generate Localizations
```bash
flutter gen-l10n
```

### 6. Generate Splash Screen
```bash
dart run flutter_native_splash:create
```

### 7. Run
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

## Supabase SQL

The `supabase/migrations/` folder contains SQL migrations. Run them in order in the Supabase SQL Editor.

## License

MIT
