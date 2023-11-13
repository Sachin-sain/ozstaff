import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/phone_login_request.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:flutter/foundation.dart';

class LoginController extends GetxController {
  bool email = true;
  bool phone = false;
  bool buttonLoading = false;
  bool isEyeON = true;
  bool isRemember = LocalStorage.getBool(GetXStorageConstants.isRemember);
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  TextEditingController emailTextController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();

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

  onEye() {
    isEyeON = !isEyeON;
    update([ControllerBuilders.loginController]);
  }

  onRemember() {
    isRemember = !isRemember;
    update([ControllerBuilders.loginController]);
  }

  rememberDetailsIfNeeded() {
    if (isRemember == true) {
      LocalStorage.writeBool(GetXStorageConstants.isRemember, true);
      LocalStorage.writeString(
          GetXStorageConstants.userEmail, emailTextController.text);
      LocalStorage.writeString(
          GetXStorageConstants.userPassword, passwordTextController.text);
      update([ControllerBuilders.loginController]);
    }
    update([ControllerBuilders.loginController]);
  }

  login(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.loginController]);
      rememberDetailsIfNeeded();
      var request = LoginRequest(
          email: emailTextController.text,
          password: passwordTextController.text,
          deviceToken: 'abc',
          deviceType: defaultTargetPlatform == TargetPlatform.android
              ? "android"
              : 'ios');
      var data = await repositoryImpl.login(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.loginController]);
        }
      }, (r) async {
        await firebaseLogin();
        // String message = r.message ?? '';
        // ToastUtils.showCustomToast(context, message, true);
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
        LocalStorage.writeList(
            GetXStorageConstants.reasonList, r.data?.availabilityReason ?? []);
        Get.toNamed(AppRoutes.dashBoard);
        // Get.toNamed(AppRoutes.otp,
        //    arguments: {'email': emailTextController.text, 'type': "email"});
        update([ControllerBuilders.loginController]);
      });
      update([ControllerBuilders.loginController]);
    } else {}
  }

  phoneLogin(BuildContext context) async {
    if (phoneKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.loginController]);
      var request = PhoneLoginRequest(mobile: phoneController.text);
      var data = await repositoryImpl.phoneLogin(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.loginController]);
        }
      }, (r) {
        String message = r.message ?? '';
        ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.otp, arguments: {
          'mobile': phoneController.text,
          'type': "mobile",
        });
        update([ControllerBuilders.loginController]);
      });
      update([ControllerBuilders.loginController]);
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
      final credential =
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
