
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ShopHiveApp());
}

class ShopHiveApp extends StatelessWidget {
  const ShopHiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopHive',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xffF5F7FB),
        useMaterial3: true,
      ),
      home:  HomeScreen(),
    );
  }
}
