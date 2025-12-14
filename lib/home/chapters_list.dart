import 'package:flutter/material.dart';
import 'package:naturalisation/home/chapter.dart';

class ChaptersList extends StatelessWidget {
  final List<Chapter> chaptersList;
  const ChaptersList({super.key, required this.chaptersList});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(8, 0, 0, 0),
          child: Text(
            'Chapters',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: chaptersList
                .map(
                  (chapter) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: chapter,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
