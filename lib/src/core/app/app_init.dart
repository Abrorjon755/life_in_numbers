import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_source/local_source.dart';

import '../../../firebase_options.dart';
import '../../features/auth/data/datasources/local/auth_local_data_source.dart';
import '../di/injection.dart';
import 'app.dart';

sealed class AppInit {
  static Future<void> run() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await setupLocator();
    _syncLocalSessionWhenFirebaseSignsOut();
    await _initAppSettings();
    await _initLocalServices();
    runApp(const App());
  }

  static Future<void> _initAppSettings() async {
    await SystemChrome.setPreferredOrientations([.portraitUp, .portraitDown]);
  }

  static Future<void> _initLocalServices() async {
    // Initialize services here
  }
}

void _syncLocalSessionWhenFirebaseSignsOut() {
  FirebaseAuth.instance.authStateChanges().listen((User? user) async {
    if (user != null) {
      return;
    }
    if (sl<LocalSource>().isUserAuthenticated) {
      await sl<AuthLocalDataSource>().clearSession();
    }
  });
}
