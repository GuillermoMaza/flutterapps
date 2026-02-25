import 'package:flutter/material.dart';
import 'package:admin/screens/login.dart';
import 'package:admin/screens/principal.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      routes: {
        '/': (context) => Login(),
        '/principal': (context) => MainScreen(),
        },
    );
  }
}

@override
Widget build(BuildContext context) {
  return Scaffold();
}
