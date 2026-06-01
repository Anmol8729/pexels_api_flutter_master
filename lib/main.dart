import 'package:flutter/material.dart';
import 'wallpaper.dart' as wp;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: wp.Wallpaper(),
    );
  }
}
