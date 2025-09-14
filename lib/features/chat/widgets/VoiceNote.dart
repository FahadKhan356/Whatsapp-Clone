import 'package:flutter/material.dart';
import 'package:voice_message_player/voice_message_player.dart';

class VoiceNote extends StatefulWidget {
  final String audiourl;
  const VoiceNote({super.key, required this.audiourl});

  @override
  State<VoiceNote> createState() => _VoiceNoteState();
}

class _VoiceNoteState extends State<VoiceNote> {
  @override
  Widget build(BuildContext context) {
    return VoiceMessagePlayer(
        controller: VoiceController(
            audioSrc: widget.audiourl,
            maxDuration: Duration(seconds: 10),
            isFile: false,
            onComplete: () {},
            onPause: () {},
            onPlaying: () {}));
  }
}
