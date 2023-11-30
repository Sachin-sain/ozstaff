import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/datasource/remote/models/response/availability_response.dart';

class LocalStorage {
  static final box = GetStorage();

  static void writeString(String key, String v) {
    box.write(key, v);
  }

  static String getString(String key) {
    return box.read(key) ?? "";
  }

  static void writeBool(String key, bool v) {
    box.write(key, v);
  }

  static bool getBool(String key) {
    return box.read(key) ?? false;
  }

  static writeList(String key, List<dynamic> list) {
    box.write(key, list);
  }

  static saveAvailabilityReasons(List<AvailabilityReason> reasons) async {
    var availabilityReasons = reasons.map((reason) => reason.toJson()).toList();
    String jsonString = jsonEncode(availabilityReasons);
    await box.write(GetXStorageConstants.reasonList, jsonString);
  }

  static List<AvailabilityReason> getAvailabilityReasons() {
    var result = box.read(GetXStorageConstants.reasonList);
    dynamic jsonData = jsonDecode(result);
    final List<AvailabilityReason> list = jsonData
        .map<AvailabilityReason>(
            (payment) => AvailabilityReason.fromJson(payment))
        .toList();
    return list;
  }

  static getList(
    String key,
  ) {
    return box.read(key);
  }

  static void clearValueByKey(String key) {
    box.remove(key);
  }

  static void setAuthToken(String token) {
    box.write(GetXStorageConstants.authToken, token);
  }

  static void setLatitude(String value) {
    box.write(GetXStorageConstants.latitude, value);
  }

  static void setLongitude(String value) {
    box.write(GetXStorageConstants.longitude, value);
  }

  static String getAuthToken() {
    return box.read(GetXStorageConstants.authToken) ?? "";
  }

  static getLatitude() {
    return box.read(GetXStorageConstants.latitude);
  }

  static getLongitute() {
    return box.read(GetXStorageConstants.longitude);
  }

  static void setFCM(String token) {
    box.write(GetXStorageConstants.fcmToken, token);
  }

  static String getFCM() {
    return box.read(GetXStorageConstants.fcmToken);
  }

  static void clear() {
    box.erase();
  }
}
