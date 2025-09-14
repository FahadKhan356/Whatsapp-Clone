import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';
import 'package:whatsapp_clone_responsive/features/status/repository/Status_repository.dart';

final statusControllerProvider = Provider((ref) {
  final statusRepository = ref.read(statusRepositiryProvider);
  return StatusController(statusRepository: statusRepository, ref: ref);
});

class StatusController {
  final StatusRepositiry statusRepository;
  final ProviderRef ref;
  StatusController({required this.statusRepository, required this.ref});

  addStatus(BuildContext context, File file) async {
    try {
      ref.watch(userauthdataProvider).whenData((value) => ref
          .read(statusRepositiryProvider)
          .addStatus(
              context: context,
              file: file,
              userName: value!.name,
              profilePic: value.profilephoto,
              phoneNumber: value.phoneno));
    } catch (e) {
      throw e.toString();
    }
  }
}
