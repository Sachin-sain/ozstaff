
import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/constants.dart';

class TicketController extends GetxController {
  final _picker = ImagePicker();
  File? image;

  Future<void> openImagePicker() async {
    final XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      update([ControllerBuilders.ticketController]);
    }
  }
}

