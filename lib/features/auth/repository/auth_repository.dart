import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/common_firebase_firestorage_repository.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/UserInformation.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/otpScreen.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/mobile_screen_layout.dart';

//AuthRepository Provider
final authRepositoryProvider = Provider((ref) => AuthRepository(
    auth: FirebaseAuth.instance, firestore: FirebaseFirestore.instance));

class AuthRepository {
  FirebaseAuth auth;
  FirebaseFirestore firestore;

  AuthRepository({required this.auth, required this.firestore});

//signin with phone number  & getting OTP
  Future<void> signinWithPhone(String phonenumber, BuildContext context) async {
    try {
      //for web otp verfication
      if (kIsWeb) {
        ConfirmationResult result =
            await auth.signInWithPhoneNumber(phonenumber);
        Navigator.pushNamed(context, Otpscreen.routename,
            arguments: result.verificationId);
      } else {
        //for android verification

        await auth.verifyPhoneNumber(
            phoneNumber: phonenumber,
            verificationCompleted: (PhoneAuthCredential credential) async {
              await auth.signInWithCredential(credential);
            },
            verificationFailed: (e) {
              throw Exception(e.message);
            },
            codeSent: ((String verificationid, int? resendToken) async {
              Navigator.pushNamed(context, Otpscreen.routename,
                  arguments: verificationid);
            }),
            codeAutoRetrievalTimeout: (String verificationid) {});
      }
    } on FirebaseAuthException catch (e) {
      showsnackbar(context: context, content: e.toString());
    }
  }

  void verifyOTP({
    required BuildContext context,
    required String otp,
    required verificationid,
  }) {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationid, smsCode: otp);

      auth.signInWithCredential(credential).then(
          (value) => Navigator.pushNamed(context, Userinformation.routename));
    } catch (e) {
      showsnackbar(context: context, content: e.toString());
    }
  }

  void saveUsertoFirebase({
    required BuildContext context,
    required Uint8List? profilepicweb,
    required File? profilepicmob,
    required ProviderRef ref,
    required String name,
  }) async {
    String photoUrl =
        'https://png.pngitem.com/pimgs/s/649-6490124_katie-notopoulos-katienotopoulos-i-write-about-tech-round.png';

    try {
      //String uid = auth.currentUser!.uid;

      if (profilepicmob != null) {
        photoUrl = await ref
                .read(CommonFirebaseFirestorageRepositoryProvider)
                .storetoFirestorage(
                    ref: '${auth.currentUser!.uid}/profilepic',
                    mobimage: profilepicmob) ??
            photoUrl;
      } else if (profilepicweb != null) {
        photoUrl = await ref
                .read(CommonFirebaseFirestorageRepositoryProvider)
                .storetoFirestorage(
                    ref: 'profilepic/${auth.currentUser!.uid}',
                    webimage: profilepicweb) ??
            photoUrl;
      } else {
        showsnackbar(context: context, content: "not valid data ");
      }

      var user = Usermodel(
          name: name,
          uid: auth.currentUser!.uid,
          profilephoto: photoUrl,
          isOnline: true,
          groupid: [],
          phoneno: auth.currentUser!.phoneNumber!);

      await firestore
          .collection('userCollection')
          .doc(auth.currentUser!.uid)
          .set(user.tomap());
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Mobilescreenlayout()),
          (route) => false);
    } catch (e) {
      //showsnackbar(context: context, content: e.toString());

      throw e.toString();
    }
  }

  Future<Usermodel?> getUserData() async {
    Usermodel? user;
    try {
      var userData = await firestore
          .collection('userCollection')
          .doc(auth.currentUser?.uid)
          .get();
      if (userData.data() != null) {
        user = Usermodel.frommap(userData.data()!);
      }
    } catch (e) {
      throw Exception(e);
    }
    return user;
  }

  void userState(bool isonline) {
    firestore
        .collection('userCollection')
        .doc(auth.currentUser!.uid)
        .update({'isOnline': isonline});
  }
}
