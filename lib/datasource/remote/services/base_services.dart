import 'dart:io';

import 'package:file_picker/file_picker.dart';

abstract class BaseService {
  Future get({required String url, Map<String, dynamic>? params});
  Future put({required String url, required Map<String, dynamic> request});
  Future post({required String url, required Map<String, dynamic> request});
  Future uploadImage({required String url, required File file});
  Future uploadVideo({required String url, required File file});
  Future uploadDocument({required String url, required FilePickerResult file});
  Future delete({required String url, required Map<String, dynamic> request});
}
