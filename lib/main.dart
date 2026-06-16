import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const SantrikuMajuApp());
}

class SantrikuMajuApp extends StatelessWidget {
  const SantrikuMajuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Santriku Maju',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}