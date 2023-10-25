
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/repository_Impl/home_repository_impl.dart';

class HomeController extends GetxController {

final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();

final controller = ValueNotifier<bool>(true);


changeAvailability() async {
  var req = AvailabilityRequest(status: '', reason: '');
  var data = await homeRepositoryImpl.changeAvailability(req);
}

}
