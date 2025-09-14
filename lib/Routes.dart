import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/Loginscreen.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/UserInformation.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/otpScreen.dart';
import 'package:whatsapp_clone_responsive/features/select_contacts/screen/Select_contacts_screen.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/Mobile_chat_screen.dart';
import 'package:whatsapp_clone_responsive/features/status/screens/confirm_status_screen.dart';

Route<dynamic> generatRoute(RouteSettings settings) {
  switch (settings.name) {
    case Loginscreen.routename:
      return MaterialPageRoute(builder: (context) => const Loginscreen());

    case Otpscreen.routename:
      final verificationid = settings.arguments as String;
      return MaterialPageRoute(
          builder: (_) => Otpscreen(verificationid: verificationid));

    case SelectContactsScreen.routename:
      return MaterialPageRoute(
          builder: (context) => const SelectContactsScreen());

    case Userinformation.routename:
      return MaterialPageRoute(builder: (context) => const Userinformation());

    case MobilechatScreen.routename:
      return MaterialPageRoute(builder: (context) {
        Map argument = settings.arguments as Map;

        return MobilechatScreen(
          name: argument['name'],
          uid: argument['uid'],
        );
      });

    case ConfrimStatusScreen.routename:
      return MaterialPageRoute(builder: (context) {
        final file = settings.arguments as File;
        return ConfrimStatusScreen(file: file);
      });

    default:
      return MaterialPageRoute(
          builder: (context) => const Scaffold(
                body: Text('Page does not exist'),
              ));
  }
}
