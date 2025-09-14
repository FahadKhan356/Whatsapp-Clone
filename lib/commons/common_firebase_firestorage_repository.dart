import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final CommonFirebaseFirestorageRepositoryProvider = Provider((ref) =>
    CommonFirebaseFirestorageRepository(
        firebaseStorage: FirebaseStorage.instance));

class CommonFirebaseFirestorageRepository {
  final FirebaseStorage firebaseStorage;
  CommonFirebaseFirestorageRepository({required this.firebaseStorage});

  Future<String?> storetoFirestorage(
      {String ref = '', Uint8List? webimage, File? mobimage}) async {
    String? photourl;
    if (mobimage != null) {
      UploadTask uploadTask =
          firebaseStorage.ref().child(ref).putFile(mobimage);
      TaskSnapshot snapshot = await uploadTask;
      photourl = await snapshot.ref.getDownloadURL();
    } else if (webimage != null) {
      UploadTask uploadTask =
          firebaseStorage.ref().child(ref).putData(webimage);
      TaskSnapshot snapshot = await uploadTask;
      photourl = await snapshot.ref.getDownloadURL();
    }
    return photourl;
  }
}
