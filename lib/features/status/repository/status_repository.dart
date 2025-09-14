import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:whatsapp_clone_responsive/commons/common_firebase_firestorage_repository.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/statusmodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';

final statusRepositiryProvider = Provider((ref) =>
    StatusRepositiry(firebaseStorage: FirebaseStorage.instance, ref: ref));

class StatusRepositiry {
  FirebaseStorage firebaseStorage;
  ProviderRef ref;
  StatusRepositiry({required this.firebaseStorage, required this.ref});

  void addStatus({
    required BuildContext context,
    required File file,
    required String userName,
    required String profilePic,
    required String phoneNumber,
  }) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    try {
      String uid = auth.currentUser!.uid;
      String statusID = const Uuid().v1();
      String? imageUrl = await ref
          .read(CommonFirebaseFirestorageRepositoryProvider)
          .storetoFirestorage(
              ref: "Status/$statusID/$uid/file", mobimage: file);

      List<Contact> contacts = [];
      if (await FlutterContacts.requestPermission()) {
        contacts = await FlutterContacts.getContacts(withProperties: true);
      }
      List<String> whocanseeIds = [];

      for (int i = 0; i < contacts.length; i++) {
        var existingContacts = await FirebaseFirestore.instance
            .collection("userCollection")
            .where("phoneno",
                isEqualTo: contacts[i].phones[0].number.replaceAll(" ", ""))
            .get();
        if (existingContacts.docs.isNotEmpty) {
          var user = Usermodel.frommap(existingContacts.docs[0].data());
          whocanseeIds.add(user.uid);
        }
      }
      print("who can see ids $whocanseeIds");

      List<String> allstatuses = [];
      var statusData = await FirebaseFirestore.instance
          .collection("statusCollection")
          .where("uid", isEqualTo: auth.currentUser!.uid)
          .get();
      if (statusData.docs.isNotEmpty) {
        StatusModel status = StatusModel.fromMap(statusData.docs[0].data());
        allstatuses = status.statuses;
        allstatuses.add(imageUrl!);
        await FirebaseFirestore.instance
            .collection("statusCollection")
            .doc(statusData.docs[0].id)
            .update({
          "statuses": allstatuses,
        });
      } else {
        allstatuses = [imageUrl!];
      }

      StatusModel statusModel = StatusModel(
          uid: uid,
          statusid: statusID,
          username: userName,
          profilepic: profilePic,
          phonenumber: phoneNumber,
          createdAt: DateTime.now(),
          statuses: allstatuses,
          whocansee: whocanseeIds);
      await FirebaseFirestore.instance
          .collection("statusCollection")
          .doc(statusID)
          .set(statusModel.toMap());
      print("status Collection created!!!!!");
    } catch (e) {
      if (context.mounted) {
        showsnackbar(context: context, content: e.toString());
      }
      print(e.toString());
    }
  }
}
