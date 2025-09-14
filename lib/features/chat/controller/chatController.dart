import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/chatmodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/messagemodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';
import 'package:whatsapp_clone_responsive/features/chat/repository/chat_Repository.dart';

final chatControllerProvider = Provider((ref) {
  final chatrepository = ref.read(chatRepositoryProvider);
  return ChatController(chatRepository: chatrepository, ref: ref);
});

class ChatController {
  ChatRepository chatRepository;
  ProviderRef ref;
  ChatController({required this.chatRepository, required this.ref});

  Stream<List<Chatmodel>> getContactsList() {
    // print("${chatRepository.getChatContacts()} chat controller");
    return chatRepository.getChatContacts();
  }

  Stream<List<Messagemodel>> getmessages({required String recieverid}) {
    return chatRepository.getMessages(recieverid: recieverid);
  }

  void sendTextMessage(
    BuildContext context,
    String text,
    String recieverUserId,
  ) {
    final messageReplay = ref.read(messageReplayProvider);
    ref
        .read(userauthdataProvider)
        .whenData((value) => ref.read(chatRepositoryProvider).sendTextMeassage(
              context: context,
              text: text,
              recieverUserId: recieverUserId,
              senderUser: value!,
              messageReplay: messageReplay,
            ));
  }

  void sendFileMessage(String recieverId, File? file, MessageEnum messageEnum) {
    final messageReplay = ref.read(messageReplayProvider);

    ref.read(userauthdataProvider).whenData((value) => ref
        .read(chatRepositoryProvider)
        .sendFileMessage(
            recieverId: recieverId,
            senderUser: value!,
            ref: ref,
            file: file!,
            messageEnum: messageEnum,
            messageReplay: messageReplay));
  }

  void sendGifMessage(BuildContext context, String recieveruid, String? gifUrl,
      MessageEnum messagetype) {
    final messageReplay = ref.read(messageReplayProvider);

    int gifUrlPartIndex = gifUrl!.lastIndexOf('-') + 1;
    String gifUrlPart = gifUrl.substring(gifUrlPartIndex);
    String newgifUrl = 'https://i.giphy.com/media/$gifUrlPart/200.gif';

    ref.read(userauthdataProvider).whenData((value) {
      if (value != null) {
        chatRepository.sendGif(
            context, recieveruid, value, newgifUrl, messagetype, messageReplay);
      } else {
        showsnackbar(context: context, content: "value is null");
      }
    });
  }

  void setChatMessageSeen(
    BuildContext context,
    String recieverId,
    String messageId,
  ) async {
    chatRepository.setChatMessageSeen(context, recieverId, messageId);
  }
}
