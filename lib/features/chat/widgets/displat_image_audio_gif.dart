import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/features/chat/widgets/VoiceNote.dart';

import 'package:whatsapp_clone_responsive/features/chat/widgets/cashedVideo.dart';

class DisplayImageAudioGif extends StatelessWidget {
  final String text;
  final MessageEnum type;

  const DisplayImageAudioGif({
    super.key,
    required this.type,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return type == MessageEnum.text
        ? Consumer(builder: (context, ref, child) {
            var messageReplay = ref.watch(messageReplayProvider);
            bool isShowReplay = messageReplay != null;
            return Text(text,
                style: TextStyle(
                    fontSize: 16,
                    color: isShowReplay ? Colors.white : Colors.black));
          })
        : type == MessageEnum.image
            ? CachedNetworkImage(
                imageUrl: text,
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              )
            : type == MessageEnum.gif
                ? CachedNetworkImage(imageUrl: text)
                : type == MessageEnum.video
                    ? VideoCashedMessage(videoUrl: text)
                    : VoiceNote(audiourl: text);
  }
}
