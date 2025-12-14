import 'package:flutter/material.dart';
import 'package:naturalisation/sections/sections_screen.dart';

class Chapter extends StatelessWidget {
  final int id;
  final String title;
  final String description;
  const Chapter({
    super.key,
    required this.id,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle tap event here
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SectionsScreen(chapter: this),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.deepPurple,
        ),
        width: 250,
        height: 250,
        padding: const EdgeInsets.all(16.0),
        child: ChapterContent(
          id: id,
          title: title,
          description: description,
        ),
      ),
    );
  }
}

class ChapterContent extends Chapter {
  const ChapterContent({
    super.key,
    required super.id,
    required super.title,
    required super.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          description,
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ],
    );
  }
}
