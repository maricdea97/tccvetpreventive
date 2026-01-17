import 'package:flutter/material.dart';
import 'features/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vet Preventive',
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
