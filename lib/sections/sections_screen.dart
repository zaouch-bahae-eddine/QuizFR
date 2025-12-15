import 'package:flutter/material.dart';
import 'package:naturalisation/home/chapter.dart';
import 'package:naturalisation/sections/section_header_delegate.dart';
import 'package:naturalisation/sections/section_item.dart';

class SectionsScreen extends StatefulWidget {
  final Chapter chapter;
  const SectionsScreen({
    super.key,
    required this.chapter,
  });

  @override
  State<SectionsScreen> createState() => _SectionsScreenState();
}

class _SectionsScreenState extends State<SectionsScreen> {
  int? selectedSectionId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: SectionHeadrDelegate(
              title: widget.chapter.title,
              description: widget.chapter.description,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => 
              SectionItem(
                id: i,
                title: 'Section ${i + 1}',
                onTap: () => onSectionTap(i),
                isSelected: selectedSectionId == i,
              ),
              childCount: 10,
            ),
          ),
        ],
      ),
    );
  }

  void onSectionTap(int id) {
    setState(() {
      selectedSectionId = id;
    });
  }
}
