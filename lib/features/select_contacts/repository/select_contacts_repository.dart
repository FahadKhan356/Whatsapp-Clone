import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/Mobile_chat_screen.dart';

final selectContactsRepositoryProvider = Provider(
    (ref) => SelectContactsRepository(firestore: FirebaseFirestore.instance));

class SelectContactsRepository {
  final FirebaseFirestore firestore;

  SelectContactsRepository({required this.firestore});
  List<Contact> contacts = [];
  Future<List<Contact>> getContacts() async {
    try {
      if (await FlutterContacts.requestPermission()) {
        contacts = await FlutterContacts.getContacts(withProperties: true);
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    return contacts;
  }

  void selectContact(Contact selectContact, BuildContext context) async {
    bool isfound = false;
    try {
      var userCollection = await firestore.collection('userCollection').get();

      for (var document in userCollection.docs) {
        var userData = Usermodel.frommap(document.data());

        String selectedmobileno =
            selectContact.phones[0].number.replaceAll(' ', '');
        if (userData.phoneno == selectedmobileno) {
          isfound = true;
          Navigator.pushNamed(context, MobilechatScreen.routename, arguments: {
            'name': userData.name,
            'uid': userData.uid,
          });
        }

        print(selectContact.phones[0].number);
      }
      if (!isfound) {
        showsnackbar(
            context: context, content: 'this contact is not exist in this app');
      }
    } catch (e) {
      showsnackbar(context: context, content: e.toString());
    }
  }

  Stream<Usermodel> userData(String uid) {
    return firestore
        .collection('userCollection')
        .doc(uid)
        .snapshots()
        .map((event) => Usermodel.frommap(event.data()!));
  }
}
