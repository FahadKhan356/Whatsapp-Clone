import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';
import 'package:whatsapp_clone_responsive/features/auth/repository/auth_repository.dart';

final userauthdataProvider = FutureProvider((ref) {
  final authcontroller = ref.watch(authcontrollerProvider);
  return authcontroller.getUserAuthData();
});

final authcontrollerProvider = Provider((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthController(authRepository: authRepository, ref: ref);
});

class AuthController {
  AuthRepository authRepository;
  ProviderRef ref;
  AuthController({required this.authRepository, required this.ref});

  void signinPhone(String phonenumber, BuildContext context) {
    authRepository.signinWithPhone(phonenumber, context);
  }

//verifyOTP

  void verifyOTP(
      {required BuildContext context,
      required String otp,
      required verificationid}) {
    authRepository.verifyOTP(
        context: context, otp: otp, verificationid: verificationid);
  }

  void saveUsertoFirebase(
    BuildContext context,
    Uint8List? profilepicweb,
    File? profilepicmob,
    String name,
  ) {
    authRepository.saveUsertoFirebase(
        context: context,
        profilepicmob: profilepicmob,
        profilepicweb: profilepicweb,
        name: name,
        ref: ref);
  }

  Future<Usermodel?> getUserAuthData() async {
    Usermodel? user;
    user = await authRepository.getUserData();
    return user;
  }

  void userState(bool isonline) {
    authRepository.userState(isonline);
  }
}
