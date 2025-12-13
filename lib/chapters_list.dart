import 'package:flutter/material.dart';
import 'package:naturalisation/chapter.dart';

class ChaptersList extends StatelessWidget {
  final List<Chapter> chaptersList;
  const ChaptersList({super.key, required this.chaptersList});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
            child: [
              Container(
                child: Text(
                  'Chapters',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.deepPurple,
                ),
              ),
              Row(
                children: chaptersList
                    .map(
                      (chapter) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: chapter,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
    );
  }
}
