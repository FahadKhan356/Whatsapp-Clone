import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/features/status/controller/Status_Controller.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class ConfrimStatusScreen extends ConsumerWidget {
  static const String routename = '/confirm_status_screen';
  final File? file;
  const ConfrimStatusScreen({super.key, required this.file});

  void addstatus(WidgetRef ref, BuildContext context) {
    ref.read(statusControllerProvider).addStatus(context, file!);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AspectRatio(
        aspectRatio: 9 / 16,
        child: Image.file(file!),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addstatus(ref, context),
        child: const Icon(
          Icons.add_a_photo_outlined,
          size: 30,
          color: tabColor,
        ),
      ),
    );
  }
}
