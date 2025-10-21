// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/todo_provider.dart';
import './screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider akan "menyediakan" TodoProvider
    // ke semua widget di bawahnya, termasuk HomeScreen.
    return ChangeNotifierProvider(
      create: (context) => TodoProvider(),
      child: MaterialApp(
        title: 'To-Do App',
        theme: ThemeData.dark(), // Menggunakan tema gelap agar keren
        home: HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}