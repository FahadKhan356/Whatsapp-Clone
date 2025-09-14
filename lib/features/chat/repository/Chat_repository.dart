import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:whatsapp_clone_responsive/commons/common_firebase_firestorage_repository.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/chatmodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/messagemodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';

final chatRepositoryProvider = Provider((ref) => ChatRepository(
    auth: FirebaseAuth.instance, firestore: FirebaseFirestore.instance));

class ChatRepository {
  FirebaseAuth auth;
  FirebaseFirestore firestore;

  ChatRepository({required this.auth, required this.firestore});
  Stream<List<Messagemodel>> getMessages({required String recieverid}) {
    print('start..............messages');
    return firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .collection('chatCollection')
        .doc(recieverid)
        .collection('messageCollection')
        .orderBy('timeSent')
        .snapshots()
        .map((event) {
      List<Messagemodel> messagelist = [];
      for (var document in event.docs) {
        print('mid....................messages ');
        messagelist.add(Messagemodel.fromMap(document.data()));
      }
      return messagelist;
    });
  }

  Stream<List<Chatmodel>> getChatContacts() {
    print('start..............');

    return firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .collection('chatCollection')
        .snapshots()
        .asyncMap((event) async {
      List<Chatmodel> contacts = [];
      for (var document in event.docs) {
        var chatContact = Chatmodel.frommap(document.data());
        print('mid.................... ${chatContact.lastMessage}');
        var userData = await firestore
            .collection('userCollection')
            .doc(chatContact.contactId)
            .get();
        var user = Usermodel.frommap(userData.data()!);
        print('${user.name} end........................');
        print('${chatContact.timeSent} timeeee........................');

        contacts.add(Chatmodel(
          name: user.name,
          profilPic: user.profilephoto,
          contactId: chatContact.contactId,
          timeSent: chatContact.timeSent,
          lastMessage: chatContact.lastMessage,
        ));
      }

      return contacts;
    });
  }

  void _saveDataToContactsSublist(
    Usermodel recieverUser,
    Usermodel senderuser,
    String text,
    DateTime timesent,
    String recieveruid,
  ) async {
    //for senderside//user->senderid->chatcollection->recieverid->chatdata
    var senderChatData = Chatmodel(
        name: recieverUser.name,
        profilPic: recieverUser.profilephoto,
        contactId: recieveruid,
        timeSent: timesent,
        lastMessage: text);
    await firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .collection('chatCollection')
        .doc(recieveruid)
        .set(senderChatData.tomap());

    //for recieverside//user->recieverid->chatcollection->senderid->chatdata
    var recieverChatData = Chatmodel(
        name: senderuser.name,
        profilPic: senderuser.profilephoto,
        contactId: senderuser.uid,
        timeSent: timesent,
        lastMessage: text);
    await firestore
        .collection('userCollection')
        .doc(recieveruid)
        .collection('chatCollection')
        .doc(auth.currentUser!.uid)
        .set(recieverChatData.tomap());
  }

  void _saveDataToMessageCollection(
    String recieverId,
    String text,
    String messageId,
    MessageEnum messageType,
    DateTime timeSent,
    String senderUsername,
    String recieverUsername,
    MessageReplay? messageReplay,
  ) async {
    //for senderside
    var senderMessageData = Messagemodel(
      senderId: auth.currentUser!.uid,
      recieverId: recieverId,
      text: text,
      messageId: messageId,
      timeSent: timeSent,
      type: messageType,
      isSeen: false,
      repliedMessage: messageReplay == null ? '' : messageReplay.repliedMessage,
      repliedto: messageReplay == null
          ? ''
          : messageReplay.isme
              ? senderUsername
              : recieverUsername,
      repliedMessageType: messageReplay == null
          ? MessageEnum.text
          : messageReplay.replayMessageType,
      //messageReplay == null
      //     ? MessageEnum.text
      //     : messageReplay.replayMessageType,
    );

    await firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .collection('chatCollection')
        .doc(recieverId)
        .collection('messageCollection')
        .doc(messageId)
        .set(senderMessageData.toMap());

    //for recieverside
    await firestore
        .collection('userCollection')
        .doc(recieverId)
        .collection('chatCollection')
        .doc(auth.currentUser!.uid)
        .collection('messageCollection')
        .doc(messageId)
        .set(senderMessageData.toMap());
  }

  void sendTextMeassage(
      {required BuildContext context,
      required String text,
      required String recieverUserId,
      required Usermodel senderUser,
      required MessageReplay? messageReplay,
      required}) async {
    try {
      var timesent = DateTime.now();
      var reciever = await firestore
          .collection('userCollection')
          .doc(recieverUserId)
          .get();
      var recieverUserData = Usermodel.frommap(reciever.data()!);

      //saveDataToContactsSublist
      _saveDataToContactsSublist(
          recieverUserData, senderUser, text, timesent, recieverUserId);
      var messageId = const Uuid().v1();

      _saveDataToMessageCollection(
          recieverUserId,
          text,
          messageId,
          MessageEnum.text,
          timesent,
          senderUser.name,
          recieverUserData.name,
          messageReplay);
    } catch (e) {
      showsnackbar(context: context, content: e.toString());
    }
  }

  void sendFileMessage({
    required String recieverId,
    required Usermodel senderUser,
    required ProviderRef ref,
    required File file,
    required MessageEnum messageEnum,
    required MessageReplay? messageReplay,
  }) async {
    var timeSent = DateTime.now();
    String messageId = const Uuid().v1();
    var imageUrl = await ref
        .read(CommonFirebaseFirestorageRepositoryProvider)
        .storetoFirestorage(
          ref:
              '/chats/${messageEnum.type}/${auth.currentUser!.uid}/$recieverId/$messageId/',
          mobimage: file,
        );

    var user =
        await firestore.collection('userCollection').doc(recieverId).get();
    var recieverModel = Usermodel.frommap(user.data()!);

    String chatContactType;

    switch (messageEnum) {
      case MessageEnum.image:
        chatContactType = '📷';
        break;
      case MessageEnum.video:
        chatContactType = '🎞️';
        break;
      case MessageEnum.gif:
        chatContactType = 'GIF';
        break;
      case MessageEnum.audio:
        chatContactType = 'Audio';
      default:
        chatContactType = '';
    }
    _saveDataToContactsSublist(
        recieverModel, senderUser, chatContactType, timeSent, recieverId);
    _saveDataToMessageCollection(recieverId, imageUrl!, messageId, messageEnum,
        timeSent, senderUser.name, recieverModel.name, messageReplay);
  }

  void sendGif(
      BuildContext context,
      String recieveruid,
      Usermodel senderuser,
      String gifUrl,
      MessageEnum messagetype,
      MessageReplay? messageReplay) async {
    try {
      var timesent = DateTime.now();
      String messageid = const Uuid().v1();
      Usermodel? recieverUserData;
      var reciever =
          await firestore.collection('userCollection').doc(recieveruid).get();
      recieverUserData = Usermodel.frommap(reciever.data()!);

      _saveDataToContactsSublist(
          recieverUserData, senderuser, "GIF", timesent, recieveruid);
      _saveDataToMessageCollection(recieveruid, gifUrl, messageid, messagetype,
          timesent, senderuser.name, recieverUserData.name, messageReplay);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

//seen feature
  void setChatMessageSeen(
    BuildContext context,
    String recieverId,
    String messageId,
  ) async {
    await firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .collection('chatCollection')
        .doc(recieverId)
        .collection('messageCollection')
        .doc(messageId)
        .update({'isSeen': true});

    await firestore
        .collection('userCollection')
        .doc(recieverId)
        .collection('chatCollection')
        .doc(auth.currentUser!.uid)
        .collection('messageCollection')
        .doc(messageId)
        .update({'isSeen': true});
  }
}
