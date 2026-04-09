import 'package:flutter/material.dart';
import 'views/home_screen.dart';

void main() => runApp(const AgendaApp());

class AgendaApp extends StatelessWidget {
  const AgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgendaApp MVC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E5FA8),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}