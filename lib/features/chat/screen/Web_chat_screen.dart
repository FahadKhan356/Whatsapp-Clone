import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Loader.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/messagemodel.dart';
import 'package:whatsapp_clone_responsive/features/chat/controller/chatController.dart';
import 'package:whatsapp_clone_responsive/widgets/My_message_card.dart';
import 'package:whatsapp_clone_responsive/widgets/Sender_message_card.dart';

class Webchatscreen extends ConsumerStatefulWidget {
  final String uid;

  Webchatscreen({
    super.key,
    required this.uid,
  });

  @override
  ConsumerState<Webchatscreen> createState() => _WebchatscreenState();
}

class _WebchatscreenState extends ConsumerState<Webchatscreen> {
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    messageController.dispose();
  }

  // void onMessageSwipe(
  //     {required String message,
  //     required bool isme,
  //     required MessageEnum messageEnum}) {
  //   ref
  //       .read(messageReplayProvider.notifier)
  //       .update((state) => MessageReplay(message, isme, messageEnum));
  // }

  ScrollController messageController = ScrollController();
  @override
  Widget build(
    BuildContext context,
  ) {
    // FirebaseAuth auth = FirebaseAuth.instance;

    return StreamBuilder<List<Messagemodel>>(
        stream: ref
            .watch(chatControllerProvider)
            .getmessages(recieverid: widget.uid),
        builder: (context, snapshot) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (messageController.hasClients) {
              messageController
                  .jumpTo(messageController.position.maxScrollExtent);
            }
          });
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Loader();
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(fontSize: 25, color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'There is no messages',
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
            );
          } else if (snapshot.hasData) {
            print('data exists');
          }

          return ListView.builder(
            controller: messageController,
            itemCount: snapshot.data!.length,
            itemBuilder: ((context, index) {
              var data = snapshot.data![index];
              if (!data.isSeen &&
                  data.recieverId == FirebaseAuth.instance.currentUser!.uid) {
                ref
                    .read(chatControllerProvider)
                    .setChatMessageSeen(context, widget.uid, data.messageId);
              }
              if (data.senderId == FirebaseAuth.instance.currentUser!.uid) {
                return MymessageCard(
                  messageEnum: data.type,
                  message: data.text,
                  date: DateFormat.Hm().format(data.timeSent),
                  onleftswipe: () {
                    // onMessageSwipe(
                    //     isme: true, message: data.text, messageEnum: data.type);
                    ref.read(messageReplayProvider.notifier).update(
                        (state) => MessageReplay(data.text, true, data.type));
                  },
                  username: data.repliedto,
                  repliedMessageType: data.repliedMessageType,
                  repliedMessage: data.repliedMessage,
                  isSeen: data.isSeen,
                );
              }
              return SendermessageCard(
                  message: data.text,
                  date: DateFormat.Hm().format(data.timeSent));
            }),
          );
        });
  }
}
