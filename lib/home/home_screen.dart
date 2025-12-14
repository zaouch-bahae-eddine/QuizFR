import 'package:flutter/material.dart';
import 'package:naturalisation/home/chapter.dart';
import 'package:naturalisation/home/chapters_list.dart';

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
            id: 1,
            title: 'Chapter 1',
            description: 'Histoire de la France',
          ),
          Chapter(
            id: 2,
            title: 'Chapter 2',
            description: 'Géographie de la France',
          ),
          Chapter(
            id: 3,
            title: 'Chapter 3',
            description: "Institutions et vie politique",
          ),
        ]),

      )
    );
  }
}