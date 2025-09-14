import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Loader.dart';
import 'package:whatsapp_clone_responsive/features/chat/widgets/bottomformfield.dart';
import 'package:whatsapp_clone_responsive/features/select_contacts/controller/select_contacts_controller.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/Web_chat_screen.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class MobilechatScreen extends ConsumerWidget {
  static const String routename = "/mobile-chatscreen";
  final String name;
  final String uid;
  MobilechatScreen({
    required this.name,
    required this.uid,
    super.key,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: searchBarColor,
        title: StreamBuilder(
            stream:
                ref.read(SelectContactsControllerProvider).userDataById(uid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Loader();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  Text(
                    snapshot.data!.isOnline ? 'online' : 'offline',
                    style: const TextStyle(fontSize: 13, color: tabColor),
                  ),
                ],
              );
            }),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.video_call,
            ),
            color: Colors.white,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.call,
            ),
            color: Colors.white,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
            color: Colors.white,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Webchatscreen(
              uid: uid,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Bottomformfield(
              recieverUid: uid,
            ),
          ),
        ],
      ),
    );
  }
}
