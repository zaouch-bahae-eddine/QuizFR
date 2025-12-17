import 'package:flutter/material.dart';

class AudioComponent extends StatefulWidget{
  final String audioFile;
  const AudioComponent({super.key, required this.audioFile});

  @override
  State<AudioComponent> createState() => _AudioComponentState();
}

class _AudioComponentState extends State<AudioComponent>{
  @override
  Widget build(BuildContext context){
    return Container(
      height: 100,
      color: Colors.blueGrey,
      child: Center(
        child: Text(
          'Audio Player for ${widget.audioFile}',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}