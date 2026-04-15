import 'package:flutter/material.dart';
import 'package:window_size/window_size.dart';

import 'color_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsFlutterBinding.ensureInitialized();
    setWindowTitle("Color Changer - Click to change color!");
    
    return const MaterialApp(
      home: ColorScreen(),
      title: 'Color Changer',
      debugShowCheckedModeBanner: false,
    );
  }
}