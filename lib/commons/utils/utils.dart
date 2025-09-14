import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:enough_giphy_flutter/enough_giphy_flutter.dart';

Future<File?> pickImageFromGallerymob(BuildContext context) async {
  File? selected;
  try {
    final pickedimage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedimage != null) {
      selected = File(pickedimage.path);
    }
  } catch (e) {
    throw e.toString();
    // showsnackbar(context: context, content: e.toString());
  }
  return selected;
}

Future<Uint8List> pickimagefromdekstopweb(BuildContext context) async {
  Uint8List webimage = Uint8List(8);
  try {
    final pickedimage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedimage != null) {
      webimage = await pickedimage.readAsBytes();
    }
  } catch (e) {
    showsnackbar(context: context, content: e.toString());
  }

  return webimage;
}

Future<File?> pickVideo(BuildContext context) async {
  File? videoURL;
  try {
    var video = await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (video != null) {
      videoURL = File(video.path);
    }
  } catch (e) {
    e.toString();
  }
  return videoURL;
}

Future<GiphyGif?> pickGif(BuildContext context) async {
  GiphyGif? gif;
  // String productKey = 'H9KNEjb4bbJ04vqbgSQ3aimOfWpzN1qF';
  try {
    gif = await Giphy.getGif(
      context: context,
      apiKey: 'H9KNEjb4bbJ04vqbgSQ3aimOfWpzN1qF',
    );

    if (gif != null) {
      print('GIF URL: ${gif.url}');
      print('GIF ID: ${gif.id}');
      print('GIF URL: ${gif.url}');
    } else {
      print('No GIF selected');
    }
  } catch (e) {
    showsnackbar(context: context, content: e.toString());
  }
  return gif;
}
