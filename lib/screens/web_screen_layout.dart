import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:whatsapp_clone_responsive/widgets/BottommessageBar.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/ContactList.dart';
import 'package:whatsapp_clone_responsive/widgets/WebProfileBar.dart';
import 'package:whatsapp_clone_responsive/widgets/Web_chat_appbar.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/Web_chat_screen.dart';
import 'package:whatsapp_clone_responsive/widgets/Websearchbar.dart';

class Webscreenlayout extends StatelessWidget {
  const Webscreenlayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const WebprofileBar(),
                  const Websearchbar(),
                  Container(
                      height: MediaQuery.of(context).size.height,
                      child: const Contactlist()),
                ],
              ),
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.75,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      'assets/backgroundImage.png',
                    ),
                    fit: BoxFit.cover)),
            child: Column(
              children: [
                WebchatAppbar(),
                Expanded(
                    child: Webchatscreen(
                  uid: 'dsds',
                )),
                BottommessageBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
