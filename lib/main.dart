import 'package:flutter/material.dart';
import 'package:todo_app/screens/Home_Screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueGrey,
          brightness: Brightness.dark  
        ).copyWith(
          secondary: const Color.fromARGB(255, 0, 170, 255),
          onSecondary: Colors.blueGrey
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}
