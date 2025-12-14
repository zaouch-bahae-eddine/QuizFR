import 'package:flutter/material.dart';

class SectionItem extends StatefulWidget {
  final String title;
  final String description;

  const SectionItem({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<SectionItem> createState() => _SectionItemState();
}

class _SectionItemState extends State<SectionItem> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title),
      subtitle: Text(widget.description),
    );
  }
}
