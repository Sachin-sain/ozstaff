
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';

class ShiftController extends GetxController {
  bool previous = false;
  bool current = true;
  bool next = false;

  onPrevious() {
    previous = true;
    current = false;
    next = false;
    update([ControllerBuilders.shiftController]);
  }
  onCurrent() {
    previous = false;
    current = true;
    next = false;
    update([ControllerBuilders.shiftController]);
  }

  onNext() {
    previous = false;
    current = false;
    next = true;
    update([ControllerBuilders.shiftController]);
  }
}