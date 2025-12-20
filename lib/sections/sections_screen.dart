import 'package:flutter/material.dart';
import 'package:naturalisation/audio/audio_manager.dart';
import 'package:naturalisation/home/chapter.dart';
import 'package:naturalisation/sections/section_header_delegate.dart';
import 'package:naturalisation/sections/section_item.dart';
import 'package:naturalisation/audio/audio_component.dart';
class SectionsScreen extends StatefulWidget {
  final Chapter chapter;
  final AudioManager audioManager = AudioManager();

  SectionsScreen({super.key, required this.chapter}) {
    audioManager.loadAudioPlaylist(chapter.id);
  }

  @override
  State<SectionsScreen> createState() => _SectionsScreenState();
}

class _SectionsScreenState extends State<SectionsScreen> {
  int? selectedSectionId;
    final sections = [
    {'id': 1, 'title': 'Section 1', 'audio': 'audio1.mp3'},
    {'id': 2, 'title': 'Section 2', 'audio': 'audio2.mp3'},
    {'id': 3, 'title': 'Section 3', 'audio': 'audio3.mp3'},
    {'id': 4, 'title': 'Section 4', 'audio': 'audio4.mp3'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: SectionHeadrDelegate(
                  title: widget.chapter.title,
                  description: widget.chapter.description,
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate([
                  SizedBox(height: 16),
                  for (var section in sections) SectionItem(
                    id: section['id'] as int,
                    title: section['title'] as String,
                    onTap: () => onSectionTap(section['id'] as int),
                    isSelected: selectedSectionId == section['id'],
                  ),
                  AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    child: SizedBox(
                      height: selectedSectionId != null ? 180 : 10,
                    ), // Extra space for the bottom container
                  ),
                ]),
              ),
            ],
          ),
          AnimatedPositioned(
            duration: Duration(milliseconds: 360),
            curve: Curves.easeInOutCirc,
            bottom: selectedSectionId != null ? 0 : -160,
            left: 0,
            right: 0,
            child: AudioComponent(
              audioFile: 'test_audio.mp3',
            ),
          ),
        ],
      ),
    );
  }


  void onSectionTap(int id) {
    setState(() {
      if (selectedSectionId == id) {
        selectedSectionId = null;
        widget.audioManager.stop();
        return;
      }
      selectedSectionId = id;
      // You can add logic here to play the audio associated with the selected section
      final selectedSection = sections.firstWhere((section) => section['id'] == id);
      print('Playing audio: ${selectedSection['audio']}');
      widget.audioManager.play(id - 1);
    });
  }
}
