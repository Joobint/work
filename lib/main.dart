import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'image_provider.dart';
import 'HomeScreen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create:
          (_) =>
          ImageProviderClass(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
      false,
      title: 'Picsum Gallery',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}