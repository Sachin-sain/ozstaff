import 'dart:io';
import 'package:dio/dio.dart';

class MultiPart{

   upload(File? image) async {
    if (image == null) return;

    String? fileName = image.path.split('/').last;

    FormData formData = FormData();

    formData.files.addAll([MapEntry(
        "image",
        await MultipartFile.fromFile(image.path ?? '', filename: fileName),
      ),

    ]);
    return formData;
  }
}


