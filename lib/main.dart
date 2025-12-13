import 'package:flutter/material.dart';
import 'package:naturalisation/chapter.dart';
import 'package:naturalisation/chapters_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Basics',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Basics'),
      ),
      body: Center(
        child: const ChaptersList(chaptersList: [
          Chapter(
            title: 'Chapter 1',
            description: 'Histoire de la France',
          ),
          Chapter(
            title: 'Chapter 2',
            description: 'Géographie de la France',
          ),
          Chapter(
            title: 'Chapter 3',
            description: "Institutions et vie politique",
          ),
        ]),

      )
    );
  }
}
