import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/mock_data_service.dart';
import 'ui/screens/main_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [Provider(create: (_) => MockDataService())],
      child: const BreatheSafeApp(),
    ),
  );
}

class BreatheSafeApp extends StatelessWidget {
  const BreatheSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Breathe Safe',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF222E50),
        scaffoldBackgroundColor: const Color(0xFF222E50),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF222E50),
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF222E50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      home: const MainScreen(),
    );
  }
}
