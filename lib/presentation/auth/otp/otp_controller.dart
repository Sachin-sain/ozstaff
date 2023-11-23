import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/otp_request.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class OtpController extends GetxController {
  bool buttonLoading = false;
  final focusNode = FocusNode();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();
  final type = Get.arguments['type'];
  final email = Get.arguments['email'];
  final mobile = Get.arguments['mobile'];

  otp(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.otp]);
      var request = OtpRequest(
          login: type == 'email' ? email : mobile,
          otp: otpController.text,
          type: type == 'email' ? 'email' : 'mobile',
          deviceToken: LocalStorage.getFCM());
      var data = await repositoryImpl.otp(request);
      data.fold((l) {
        if (l is ServerFailure) {
          CommonAlert.showAlert(context: context, message: l.message);
          buttonLoading = false;
          update([ControllerBuilders.otp]);
        }
      }, (r) async {
        await firebaseLogin();
        buttonLoading = false;
        LocalStorage.writeString(
            GetXStorageConstants.userId, r.data?.id.toString() ?? '');
        LocalStorage.writeString(GetXStorageConstants.userName,
            "${r.data?.firstName.toString()} ${r.data?.lastName.toString()}");
        LocalStorage.writeString(
            GetXStorageConstants.email, r.data?.email ?? '');
        LocalStorage.setAuthToken(r.data?.token ?? '');
        LocalStorage.writeBool(GetXStorageConstants.isUserLogged, true);
        LocalStorage.writeString(GetXStorageConstants.availability,
            r.data?.employeeType.toString() ?? '');
        LocalStorage.writeString(
            GetXStorageConstants.profilePic, r.data?.profilePhotoUrl ?? '');
        LocalStorage.saveAvailabilityReasons(r.data?.availabilityReason ?? []);
        // LocalStorage.writeList(
        //     GetXStorageConstants.reasonList, r.data?.availabilityReason ?? []);
        Get.toNamed(AppRoutes.dashBoard);
        update([ControllerBuilders.otp]);
      });
      update([ControllerBuilders.otp]);
    } else {}
  }

  firebaseLogin() async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: LocalStorage.getString(GetXStorageConstants.email),
        password: Constants.kFirebasePassword,
      );
      final userId = credential.user?.uid ?? '';
      LocalStorage.writeString(GetXStorageConstants.firebaseID, userId);
      print('Firebase logged email. $userId');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        createFirebaseUserIfNotExist();
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }

  createFirebaseUserIfNotExist() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: LocalStorage.getString(GetXStorageConstants.email),
        password: Constants.kFirebasePassword,
      );
      await firebaseLogin();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }
}
