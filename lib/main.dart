import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(const LifePassAI());
}

class LifePassAI extends StatelessWidget {
  const LifePassAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'LifePass AI',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}
