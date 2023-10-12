import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';

class JobController extends GetxController {
  bool job = true;
  bool appliedJobs = false;

  onJob() {
    job = true;
    appliedJobs = false;
    update([ControllerBuilders.jobController]);
  }
  onApplied() {
    job = false;
    appliedJobs = true;
    update([ControllerBuilders.jobController]);
  }
}