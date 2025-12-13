import 'package:flutter/material.dart';

class Chapter extends StatelessWidget {
  final String title;
  final String description;
  const Chapter({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.deepPurple,
      ),
        width: 250,
        height: 250,
        padding: const EdgeInsets.all(16.0),
        child: ChapterContent(
          title: this.title,
          description: this.description,
        ),
    );
  }
}

class ChapterContent extends Chapter {
  const ChapterContent({super.key, required super.title, required super.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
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
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
