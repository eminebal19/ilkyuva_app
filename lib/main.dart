import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const IlkYuvaApp());
}

class IlkYuvaApp extends StatelessWidget {
  const IlkYuvaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'İlkYuva - Sahiplendirme',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}