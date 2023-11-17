import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart' as Dio;
import 'package:ozstaff/datasource/remote/services/base_client.dart';
import 'package:ozstaff/datasource/remote/services/base_services.dart';
import 'package:http_parser/http_parser.dart';

class RestClient implements BaseService {
  var dioInstance = BaseNetworkClient();

  @override
  Future get({required String url, Map<String, dynamic>? params}) async {
    try {
      final response =
          await dioInstance.getNetworkClient.get(url, queryParameters: params);
      return response.data;
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          throw Dio.LogoutException(Constants.logoutMessage);
        } else if(e.response?.statusCode == 500 ) {
          throw Dio.ServerException('Server Error');
        } else {
          Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
          final String message = errorResponse['message'];
          throw Dio.DioException(message);
        }
      }
      if (kDebugMode) {
        print(e);
      }
      throw Dio.ServerException(Constants.someThingWentWrong);
    }
  }

  @override
  Future post(
      {required String url,
      required Map<String, dynamic> request,
      Map<String, dynamic>? params}) async {
    try {
      final response = await dioInstance.getNetworkClient
          .post(url, data: request, queryParameters: params);
      return response.data;
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          throw Dio.LogoutException(Constants.logoutMessage);
        } else if(e.response?.statusCode == 500 ) {
          throw Dio.ServerException('Server Error');
        } else {
          Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
          final String message = errorResponse['message'] ?? '';
          throw Dio.DioException(message);
        }
      }
      if (kDebugMode) {
        print(e.toString());
      }
      throw Dio.ServerException(e.toString());
    }
  }

  @override
  Future put(
      {required String url, required Map<String, dynamic> request}) async {
    try {
      final response =
          await dioInstance.getNetworkClient.put(url, data: request);
      return response.data;
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          throw Dio.LogoutException(Constants.logoutMessage);
        } else if(e.response?.statusCode == 500 ) {
          throw Dio.ServerException('Server Error');
        } else {
          Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
          final String message = errorResponse['message'];
          throw Dio.DioException(message);
        }
      }
      if (kDebugMode) {
        print(e);
      }
      throw Dio.ServerException(Constants.someThingWentWrong);
    }
  }

  @override
  Future delete(
      {required String url, required Map<String, dynamic> request}) async {
    try {
      final response =
          await dioInstance.getNetworkClient.delete(url, data: request);
      return response.data;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    throw Dio.ServerException(Constants.someThingWentWrong);
  }

  @override
  Future uploadImage({required String url, required File file}) async {
    String fileName = file.path.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        file.path, filename: fileName,
        contentType: MediaType("image", "jpeg"), //important
      ),
    });
    try {
      final response =
          await dioInstance.getNetworkClient.post(url, data: formData);
      return response.data;
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          throw Dio.LogoutException(Constants.logoutMessage);
        } else if(e.response?.statusCode == 500 ) {
          throw Dio.ServerException('Server Error');
        }
        else {
          Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
          final String message = errorResponse['message'];
          throw Dio.DioException(message);
        }
      }
      if (kDebugMode) {
        print(e);
      }
      throw Dio.ServerException(Constants.someThingWentWrong);
    }
  }

  @override
  Future uploadVideo({required String url, required File file}) async {
    String fileName = file.path.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        file.path,
        filename: fileName,
        contentType: MediaType("video", "mp4"),
      ),
    });
    try {
      final response =
          await dioInstance.getNetworkClient.post(url, data: formData);
      return response.data;
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          throw Dio.LogoutException(Constants.logoutMessage);
        } else if(e.response?.statusCode == 500 ) {
          throw Dio.ServerException('Server Error');
        } else {
          Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
          final String message = errorResponse['message'];
          throw Dio.DioException(message);
        }
      }
      if (kDebugMode) {
        print(e);
      }
      throw Dio.ServerException(Constants.someThingWentWrong);
    }
  }

  @override
  Future uploadDocument({required String url, required FilePickerResult file}) async {
      String fileName = file.files.first.name;
      if (fileName.isNotEmpty) {
        FormData formData = FormData.fromMap({
          "file": await MultipartFile.fromFile(
            file.files.first.path ?? '',
            filename: fileName,
            contentType: MediaType("application", "pdf"), //important
          ),
        });

        try {
          final response = await dioInstance.getNetworkClient.post(url, data: formData);
          return response.data;
        } catch (e) {
          if (e is DioError) {
            if (e.response?.statusCode == 401) {
              throw Dio.LogoutException(Constants.logoutMessage);
            } else if(e.response?.statusCode == 500 ) {
              throw Dio.ServerException('Server Error');
            }
            else {
              Map<String, dynamic> errorResponse = jsonDecode(e.response?.data);
              final String message = errorResponse['message'];
              throw Dio.DioException(message);
            }
          }
          if (kDebugMode) {
            print(e);
          }
          throw Dio.ServerException(Constants.someThingWentWrong);
        }
      } else {
        throw Dio.ServerException("File name is empty");
      }
    }
  }


