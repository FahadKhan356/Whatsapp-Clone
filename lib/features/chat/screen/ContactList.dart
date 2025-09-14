import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Loader.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/chatmodel.dart';
import 'package:whatsapp_clone_responsive/features/chat/controller/chatController.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/Mobile_chat_screen.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';
import 'package:intl/intl.dart';

class Contactlist extends ConsumerWidget {
  const Contactlist({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: StreamBuilder<List<Chatmodel>>(
          stream: ref.watch(chatControllerProvider).getContactsList(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              print('loading');
              print(snapshot.data);
              return const Loader();
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  'There is no contact list',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              );
            } else {
              print('screennn....');
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    var contactdata = snapshot.data![index];
                    return Column(
                      children: [
                        ListTile(
                          onTap: () => Navigator.pushNamed(
                              context, MobilechatScreen.routename,
                              arguments: {
                                'name': contactdata.name,
                                'uid': contactdata.contactId,
                              }),
                          title: Text(
                            contactdata.name,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 18),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              contactdata.lastMessage,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 15),
                            ),
                          ),
                          leading: CircleAvatar(
                            backgroundImage:
                                NetworkImage(snapshot.data![index].profilPic),
                            radius: 30,
                          ),
                          trailing: Text(
                            DateFormat.Hms().format(contactdata.timeSent),
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 13),
                          ),
                        ),
                        const Divider(
                          color: dividerColor,
                          indent: 84,
                        ),
                      ],
                    );
                  });
            }
          }),
    );
  }
}
