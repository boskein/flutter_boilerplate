import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/di/injection.dart';
import 'app/app.dart';

/// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
/// CONFIGURATION — Choose your backend
/// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
const Backend activeBackend = Backend.supabase;

// Supabase credentials (get from supabase.com/dashboard)
const String supabaseUrl = 'YOUR_SUPABASE_URL';
const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize backend
  switch (activeBackend) {
    case Backend.firebase:
      await Firebase.initializeApp();
      break;
    case Backend.supabase:
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
      );
      break;
  }

  configureDependencies(backend: activeBackend);
  runApp(const MyApp());
}
