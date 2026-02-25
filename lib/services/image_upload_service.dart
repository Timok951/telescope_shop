import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class ImageUploadService {
  static Future<String?> uploadProductImage(File file) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('products')
          .child('${DateTime.now().millisecondsSinceEpoch}_${file.path.split(RegExp(r'[/\\]')).last}');
      final uploadTask = await ref.putFile(file);
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (_) {
      return null;
    }
  }
}
