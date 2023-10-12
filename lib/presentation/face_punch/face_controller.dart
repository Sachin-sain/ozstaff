import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/constants.dart';

class FaceController extends GetxController {
  final _picker = ImagePicker();
  File? frontImage;


  Future<void> openFrontImagePicker() async {
    final XFile? pickedImage = await _picker.pickImage(source: ImageSource.camera,preferredCameraDevice: CameraDevice.front);
    if (pickedImage != null) {
      frontImage = File(pickedImage.path);
      update([ControllerBuilders.faceController]);
    }
  }

}