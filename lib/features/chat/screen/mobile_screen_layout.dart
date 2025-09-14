import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/utils.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';
import 'package:whatsapp_clone_responsive/features/select_contacts/screen/Select_contacts_screen.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/ContactList.dart';
import 'package:whatsapp_clone_responsive/features/status/screens/confirm_status_screen.dart';
import 'package:whatsapp_clone_responsive/features/status/screens/status_contactsscreen.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class Mobilescreenlayout extends ConsumerStatefulWidget {
  const Mobilescreenlayout({super.key});

  @override
  ConsumerState<Mobilescreenlayout> createState() => _MobilescreenlayoutState();
}

class _MobilescreenlayoutState extends ConsumerState<Mobilescreenlayout>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  late TabController tabBarController;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    tabBarController = TabController(length: 3, vsync: this);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.resumed:
        ref.read(authcontrollerProvider).userState(true);
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        ref.read(authcontrollerProvider).userState(false);
        break;
      case AppLifecycleState.hidden:
      // TODO: Handle this case.
    }
  }

  void navigatetoSelctContactsScreen(BuildContext context) {
    Navigator.pushNamed(context, SelectContactsScreen.routename);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Whatsapp',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search),
              color: Colors.grey,
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert),
              color: Colors.grey,
            ),
          ],
          bottom: TabBar(
              controller: tabBarController,
              dividerColor: const Color.fromRGBO(33, 33, 33, 1),
              padding: const EdgeInsets.only(bottom: 5),
              indicatorColor: tabColor,
              labelColor: tabColor,
              unselectedLabelColor: Colors.grey,
              indicatorWeight: 4,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              tabs: const [
                Text('CHATS'),
                Text('STATUS'),
                Text('CALLS'),
              ]),
        ),
        body: TabBarView(
          controller: tabBarController,
          children: const [
            Contactlist(),
            StatusContactsScreen(),
            Text(
              'calls',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            if (tabBarController.index == 0) {
              navigatetoSelctContactsScreen(context);
            } else {
              File? pickedImage = await pickImageFromGallerymob(context);
              if (pickedImage != null) {
                Navigator.pushNamed(context, ConfrimStatusScreen.routename,
                    arguments: pickedImage);
              }
            }
          },
          backgroundColor: tabColor,
          child: tabBarController.index == 0
              ? const Icon(Icons.comment, color: Colors.white)
              : const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
