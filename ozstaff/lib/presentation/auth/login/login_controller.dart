
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';

class LoginController extends GetxController {
  bool email = true;
  bool phone = false;

  onEmail() {
    email = true;
    phone = false;
    update([ControllerBuilders.loginController]);
  }
  onPhone() {
    email = false;
    phone = true;
    update([ControllerBuilders.loginController]);
  }
}