import 'package:flutter/material.dart';
import 'package:swipe_to/swipe_to.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/features/chat/widgets/displat_image_audio_gif.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

// ignore: must_be_immutable
class MymessageCard extends StatelessWidget {
  final String message;
  final String date;
  MessageEnum messageEnum;
  final VoidCallback onleftswipe;
  final String username;
  final MessageEnum repliedMessageType;
  final String repliedMessage;
  final bool isSeen;

  MymessageCard({
    super.key,
    required this.message,
    required this.date,
    required this.messageEnum,
    required this.onleftswipe,
    required this.username,
    required this.repliedMessageType,
    required this.repliedMessage,
    required this.isSeen,
  });
  @override
  Widget build(BuildContext context) {
    final isReplying = repliedMessage.isNotEmpty;

    return SwipeTo(
      onLeftSwipe: (details) {
        onleftswipe();
      },
      child: Align(
        alignment: Alignment.centerRight,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 45,
          ),
          child: Card(
            elevation: 1,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            color: messageColor,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Stack(
              children: [
                Padding(
                  padding: messageEnum == MessageEnum.text
                      ? const EdgeInsets.only(
                          left: 10,
                          right: 30,
                          top: 5,
                          bottom: 20,
                        )
                      : const EdgeInsets.only(
                          left: 5,
                          top: 5,
                          right: 5,
                          bottom: 25,
                        ),
                  child: Column(
                    children: [
                      if (isReplying) ...[
                        Text(
                          username,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: backgroundColor.withOpacity(0.5),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(
                                5,
                              ),
                            ),
                          ),
                          child: DisplayImageAudioGif(
                            text: repliedMessage,
                            type: repliedMessageType,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      DisplayImageAudioGif(
                        text: message,
                        type: messageEnum,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 4,
                  right: 10,
                  child: Row(
                    children: [
                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white60,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Icon(
                        isSeen ? Icons.done_all_rounded : Icons.done,
                        color: isSeen ? Colors.blue : Colors.grey,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
