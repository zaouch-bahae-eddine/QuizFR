import 'package:flutter/material.dart';
import 'package:naturalisation/home/chapter.dart';
import 'package:naturalisation/sections/section_header_delegate.dart';

class SectionsScreen extends StatelessWidget {
  final Chapter chapter;
  const SectionsScreen({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: SectionHeadrDelegate(
              title: chapter.title,
              description: chapter.description,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => ListTile(title: Text("Item $i")),
              childCount: 40,
            ),
          ),
        ],
      ),
    );
  }
}
