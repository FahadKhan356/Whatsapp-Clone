import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/utils.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';

class Userinformation extends ConsumerStatefulWidget {
  static const String routename = '/User-location';
  const Userinformation({super.key});

  @override
  ConsumerState<Userinformation> createState() => _UserinformationState();
}

Uint8List? webimage;
File? mobimage;
final nameController = TextEditingController();

class _UserinformationState extends ConsumerState<Userinformation> {
  void selectimagemob(BuildContext context) async {
    mobimage = await pickImageFromGallerymob(context);
    setState(() {});
  }

  void selectimageweb(BuildContext context) async {
    webimage = await pickimagefromdekstopweb(context);
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    // TODO: implement dispose

    nameController.dispose();
  }

  void saveUsertoFirebase() {
    String name = nameController.text.trim();
    if (name.isNotEmpty) {
      ref.read(authcontrollerProvider).saveUsertoFirebase(
            context,
            webimage,
            mobimage,
            name,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
          child: Column(children: [
        SizedBox(height: size.width / 72),
        Center(
          child: Stack(
            children: [
              if (mobimage == null && webimage == null)
                const CircleAvatar(
                    radius: 70,
                    backgroundImage: NetworkImage(
                        'https://png.pngitem.com/pimgs/s/649-6490124_katie-notopoulos-katienotopoulos-i-write-about-tech-round.png',
                        scale: 1.1)),
              if (!kIsWeb && mobimage != null)
                CircleAvatar(
                    radius: 70,
                    backgroundImage: FileImage(
                        File(
                          mobimage!.path,
                        ),
                        scale: 1.1)),
              if (kIsWeb && webimage != null)
                CircleAvatar(
                    radius: 70,
                    backgroundImage: MemoryImage(
                      webimage!,
                      scale: 1.1,
                    )),
              Positioned(
                  top: 85,
                  bottom: 5,
                  left: 80,
                  child: IconButton(
                      onPressed: () {
                        kIsWeb
                            ? selectimageweb(context)
                            : selectimagemob(context);
                      },
                      icon: const Icon(
                        shadows: [
                          BoxShadow(
                              color: Colors.black,
                              spreadRadius: 1,
                              blurRadius: 1)
                        ],
                        Icons.add_a_photo,
                        size: 40,
                        color: Colors.white,
                      ))),
            ],
          ),
        ),
        const SizedBox(
          height: 30,
        ),
        Center(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                width: size.width * 0.8,
                child: TextFormField(
                  style:
                      TextStyle(color: Colors.white, fontSize: size.width / 36),
                  controller: nameController,
                  decoration: InputDecoration(
                    enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey)),
                    focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey)),
                    hintText: 'Enter your name',
                    hintStyle: TextStyle(
                        color: Colors.white, fontSize: size.width / 36),
                    labelStyle: TextStyle(
                        color: Colors.white, fontSize: size.width / 36),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(size.width / 72),
                child: IconButton(
                    onPressed: saveUsertoFirebase,
                    icon: Icon(
                      Icons.done,
                      size: size.width / 16,
                      color: Colors.white,
                    )),
              )
            ],
          ),
        ),
      ])),
    );
  }
}
