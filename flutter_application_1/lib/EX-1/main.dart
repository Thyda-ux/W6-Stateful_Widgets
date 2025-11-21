import 'package:flutter/material.dart';
import 'selection_widget.dart';


void main() { 
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
      );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SelectionWidget(),
            SizedBox(height: 20),
            SelectionWidget(),
            SizedBox(height: 20),
            SelectionWidget(),
            SizedBox(height: 20),
            SelectionWidget(),
          ],
        ),
      ),
    );
  }
}