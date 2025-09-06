// import 'dart:html';
import 'dart:io';

import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:universal_html/html.dart';

class EcomApiClient {
  static EcomApiClient? _instance;
  static EcomApiClient get instance => _instance ??= EcomApiClient();

  String? authToken;
  static String? mBaseUrl;
  static String? userAgent = 'Dart/2.16 (dart:io)';
  static Dio? _dio;
  static BaseOptions? options;
  CancelToken cancelToken = CancelToken();

  static Future<EcomApiClient> create(
      [String baseUrl =
          'https://ecommerce.cognitivehealthintl.com/app/api/v1/']) async {
    String localBaseUrl = '';
    localBaseUrl = baseUrl;
    mBaseUrl = localBaseUrl;
    options = BaseOptions(
      baseUrl: localBaseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    );
    _dio = Dio(options);
    _dio!.httpClientAdapter = BrowserHttpClientAdapter();
    _dio!.interceptors
        .add(LogInterceptor(responseBody: true, requestBody: true));

    if (instance.cancelToken.isCancelled) {
      instance.cancelToken = CancelToken();
    }
    debugPrint("----------- API Client Created -----------");

    return instance;
  }

  void setAuthToken() {
    // _authToken = Preferences.instance.getAuthToken();
  }

  void clearAuthToken() {
    // instance.authToken = '';
  }

  static Map<String, dynamic> get _headers {
    instance.authToken = window.localStorage['auth_token'];
    return {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': instance.authToken,
      'User-Agent': userAgent!.toLowerCase(),
    };
  }

  static Map<String, dynamic> get _encodedHeaders {
    instance.authToken = window.localStorage['auth_token'];
    return {
      'accept': '*/*',
      'Content-Type': 'application/x-www-form-urlencoded',
      'Authorization': instance.authToken,
      'User-Agent': userAgent!.toLowerCase(),
    };
  }

  static Future<ApiResponse<T>> login<T>({
    ApiObject? request,
    required String endpoint,
    JsonModelCallback? fromJson,
  }) async {
    return _exceptionWrapper(() async {
      if (endpoint.contains('http')) {
        _dio!.options.baseUrl = '';
      } else {
        _dio!.options.baseUrl = mBaseUrl!;
      }
      final resp = await _dio!.post(
        endpoint,
        // options: Options(),
        data: request,
        // cancelToken: instance.cancelToken,
      );
      if (resp.statusCode! > 199 && resp.statusCode! < 205) {
        var data = resp.data;

        instance.authToken = 'Bearer ${data['access_token']}';
        window.localStorage['auth_token'] = instance.authToken!;

        //data = data is Map ? data : {"data": data};

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.statusMessage,
      );
    });
  }

  static Future<ApiResponse<T>> post<T>(
      {ApiObject? request,
      required String endpoint,
      JsonModelCallback? fromJson,
      bool isEncodedHeaders = false}) async {
    return _exceptionWrapper(() async {
      if (endpoint.contains('http')) {
        _dio!.options.baseUrl = '';
      } else {
        _dio!.options.baseUrl = mBaseUrl!;
      }
      final resp = await _dio!.post(
        endpoint,
        options:
            Options(headers: isEncodedHeaders ? _encodedHeaders : _headers),
        data: request,
        cancelToken: instance.cancelToken,
      );
      if (resp.statusCode! > 199 && resp.statusCode! < 205) {
        var data = resp.data;

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.statusMessage,
      );
    });
  }

  static Future<ApiResponse<T>> get<T>(
      {ApiObject? request,
      required String endpoint,
      JsonModelCallback? fromJson,
      ListModelCallback? listFromJson,
      bool isEncodedHeaders = false}) async {
    return _exceptionWrapper(() async {
      if (endpoint.contains('http')) {
        _dio!.options.baseUrl = '';
      } else {
        _dio!.options.baseUrl = mBaseUrl!;
      }
      final resp = await _dio!.get(
        endpoint,
        options:
            Options(headers: isEncodedHeaders ? _encodedHeaders : _headers),
        queryParameters: request,
        cancelToken: instance.cancelToken,
      );
      if (resp.statusCode! > 199 && resp.statusCode! < 205) {
        var data = resp.data;

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
          'listFromJson': listFromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.statusMessage,
      );
    });
  }

  static Future<ApiResponse<T>> patch<T>(
      {ApiObject? request,
      required String endpoint,
      JsonModelCallback? fromJson,
      bool isEncodedHeaders = false}) async {
    return _exceptionWrapper(() async {
      if (endpoint.contains('http')) {
        _dio!.options.baseUrl = '';
      } else {
        _dio!.options.baseUrl = mBaseUrl!;
      }
      final resp = await _dio!.patch(
        endpoint,
        options:
            Options(headers: isEncodedHeaders ? _encodedHeaders : _headers),
        data: request,
        cancelToken: instance.cancelToken,
      );
      if (resp.statusCode! > 199 && resp.statusCode! < 205) {
        var data = resp.data;

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.statusMessage,
      );
    });
  }

  static Future<ApiResponse<T>> delete<T>(
      {ApiObject? request,
      required String endpoint,
      JsonModelCallback? fromJson,
      bool isEncodedHeaders = false}) async {
    return _exceptionWrapper(() async {
      if (endpoint.contains('http')) {
        _dio!.options.baseUrl = '';
      } else {
        _dio!.options.baseUrl = mBaseUrl!;
      }
      final resp = await _dio!.delete(
        endpoint,
        options:
            Options(headers: isEncodedHeaders ? _encodedHeaders : _headers),
        data: request,
        cancelToken: instance.cancelToken,
      );
      if (resp.statusCode! > 199 && resp.statusCode! < 205) {
        var data = resp.data;

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.statusMessage,
      );
    });
  }

  // static Future<ApiResponse<T>> uploadMedia<T>(
  //     {required File file,
  //     required String endpoint,
  //     required String folderName,
  //     JsonModelCallback? fromJson,
  //     bool isEncodedHeaders = false}) async {
  //   return _exceptionWrapper(() async {
  //     if (endpoint.contains('http')) {
  //       _dio!.options.baseUrl = '';
  //     } else {
  //       _dio!.options.baseUrl = mBaseUrl!;
  //     }
  //     String fileName = file.path.split('/').last;
  //     final formData = FormData.fromMap({
  //       "file": await MultipartFile.fromFile(file.path, filename: fileName),
  //       "folderName": folderName,
  //     });
  //     final resp = await _dio!.post(
  //       endpoint,
  //       options:
  //           Options(headers: isEncodedHeaders ? _encodedHeaders : _headers),
  //       data: formData,
  //       cancelToken: instance.cancelToken,
  //     );
  //     if (resp.statusCode! > 199 && resp.statusCode! < 205) {
  //       var data = resp.data;

  //       return compute(_isolatedParser, {
  //         'data': data,
  //         'code': resp.statusCode,
  //         'fromJson': fromJson,
  //       });
  //     }
  //     return ApiResponse(
  //       status: 'Error',
  //       code: resp.statusCode,
  //       message: resp.statusMessage,
  //     );
  //   });
  // }

  static Future<ApiResponse<T>> _exceptionWrapper<T>(
      Future<ApiResponse<T>> Function() apiCaller) async {
    try {
      return await apiCaller();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.unknown) {
        if (error.error is SocketException) {
          final eError = error.error as SocketException;
          return _throwException(
            eError.message,
            error.response?.statusCode,
          );
        }
        return _throwException(
          error.response?.data['message'] ??
              error.response?.statusMessage ??
              error.message,
          error.response?.statusCode,
        );
      }
      if (error.type == DioExceptionType.sendTimeout) {
        return _throwException('Request Time Out', error.response?.statusCode);
      }
      if (error.type == DioExceptionType.receiveTimeout) {
        return _throwException('Response Time Out', error.response?.statusCode);
      }
      if (error.type == DioExceptionType.badResponse) {
        if (error.message?.contains(
                'The request returned an invalid status code of 502.') ??
            false) {
          return _throwException(
            error.message,
            error.response?.statusCode,
          );
        }
        return _throwException(
          error.response?.data['message'] ??
              error.response?.statusMessage ??
              error.message,
          error.response?.statusCode,
        );
      }
      if (error.type == DioExceptionType.connectionError) {
        return _throwException(
          error.response?.data['message'] ??
              error.response?.statusMessage ??
              error.message,
          error.response?.statusCode,
        );
      }
      return ApiResponse<T>(
        status: 'Error',
        message: error.response?.data['message'] ??
            error.response?.statusMessage ??
            error.message,
        code: error.response?.statusCode,
      );
    } catch (e) {
      return ApiResponse<T>(
        status: 'Error',
        message: e.toString(),
        code: -1,
      );
    }
  }
}

ApiResponse<T> _isolatedParser<T>(Map<String, dynamic> params) {
  final data = params['data'];
  final code = params['code'];
  final fromJson = params['fromJson'];
  final listFromJson = params['listFromJson'];
  T? parsedData;
  if (listFromJson != null) {
    final List<Map<String, dynamic>> parsedList = List.from(data);
    parsedData = listFromJson(parsedList);
    return ApiResponse<T>(status: 'Ok', code: code, data: parsedData);
  }
  if (fromJson != null) {
    parsedData = fromJson(data);
    return ApiResponse<T>(status: 'Ok', code: code, data: parsedData);
  }
  return ApiResponse<T>(status: 'Ok', code: code, data: data);
}

ApiResponse<T> _throwException<T>(dynamic message, [int? code]) {
  return ApiResponse<T>(
    status: 'Error',
    message: message is List ? message.first : message,
    code: code ?? -1,
  );
}

typedef ApiObject = Map<String, dynamic>;
typedef JsonModelCallback = Function(ApiObject);
typedef ListModelCallback = Function(List<ApiObject>);

enum ApiType { login, post, get, patch }
