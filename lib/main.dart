import 'package:flutter/material.dart';
import 'LogInPage.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MonkeyDoku',
      theme: ThemeData(
        appBarTheme:AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.yellow,
          foregroundColor: Colors.white
          )
        ),
    home: const LogInPage(),
    );
  }
}