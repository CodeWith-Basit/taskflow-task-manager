import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:taskflow/Screens/splash_screen.dart';
import 'package:taskflow/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Taskflow',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
