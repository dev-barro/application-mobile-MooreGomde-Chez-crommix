import 'package:aplimoore/public/ProfilPage/WelcomePage.dart';
import 'package:aplimoore/public/bottomNavigationBar.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomePage(
        onStart: (ctx) {
          Navigator.of(ctx).pushReplacement(
            MaterialPageRoute(builder: (context) => BottonNavigationWidget()),
          );
        },
      ),
    );
  }
}
