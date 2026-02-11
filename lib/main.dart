import 'package:fellow4u/Login_Screen.dart';
import 'package:fellow4u/Screen1.dart';
import 'package:fellow4u/TripDetail/TripDetail1.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fellow4U',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00CDB4)),
        useMaterial3: true,
      ),
      home: const TripDetail1(), // Chỉ định màn hình đầu tiên hiện lên
    );
  }
}
