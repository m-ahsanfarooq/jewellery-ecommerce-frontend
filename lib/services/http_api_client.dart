import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart';

class HttpEcomApiClient {
  static HttpEcomApiClient? _instance;
  static HttpEcomApiClient get instance => _instance ??= HttpEcomApiClient();

  String? authToken;
  static String? mBaseUrl;
  static http.Client? _client;
  CancelToken cancelToken = CancelToken();

  static Future<HttpEcomApiClient> create(
      [String baseUrl =
          'https://ecommerce.cognitivehealthintl.com/api/v1/']) async {
    String localBaseUrl = '';
    localBaseUrl = baseUrl;
    mBaseUrl = localBaseUrl;
    _client = http.Client();

    debugPrint("----------- API Client Created -----------");

    return instance;
  }

  void setAuthToken() {
    authToken = window.localStorage['auth_token'];
  }

  void clearAuthToken() {
    authToken = null;
  }

  static Map<String, String> get _headers {
    instance.setAuthToken();
    return {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': instance.authToken ?? '',
    };
  }

  static Map<String, String> get _encodedHeaders {
    instance.setAuthToken();
    return {
      'accept': '*/*',
      'Content-Type': 'application/x-www-form-urlencoded',
      'Authorization': instance.authToken ?? '',
    };
  }

  static Map<String, String> get _loginHeaders {
    return {
      'Content-Type': 'application/json; charset=UTF-8',
    };
  }

  static Future<ApiResponse<T>> login<T>({
    ApiObject? request,
    required String endpoint,
    JsonModelCallback? fromJson,
  }) async {
    return _exceptionWrapper(() async {
      final uri = Uri.parse(
          endpoint.contains('http') ? endpoint : '${mBaseUrl!}$endpoint');

      final resp = await _client!.post(
        uri,
        headers: _loginHeaders,
        body: jsonEncode(request),
      );

      if (resp.statusCode >= 200 && resp.statusCode < 205) {
        var data = jsonDecode(resp.body);

        instance.authToken = 'Bearer ${data['access_token']}';
        window.localStorage['auth_token'] = instance.authToken!;

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.reasonPhrase,
      );
    });
  }

  static Future<ApiResponse<T>> post<T>({
    ApiObject? request,
    required String endpoint,
    JsonModelCallback? fromJson,
    bool isEncodedHeaders = false,
  }) async {
    return _exceptionWrapper(() async {
      final uri = Uri.parse(
          endpoint.contains('http') ? endpoint : '${mBaseUrl!}$endpoint');
      final resp = await _client!.post(
        uri,
        headers: isEncodedHeaders ? _encodedHeaders : _headers,
        body: jsonEncode(request),
      );
      if (resp.statusCode >= 200 && resp.statusCode < 205) {
        var data = jsonDecode(resp.body);

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.reasonPhrase,
      );
    });
  }

  static Future<ApiResponse<T>> get<T>({
    ApiObject? request,
    required String endpoint,
    JsonModelCallback? fromJson,
    ListModelCallback? listFromJson,
    bool isEncodedHeaders = false,
  }) async {
    return _exceptionWrapper(() async {
      final uri = Uri.parse(
              endpoint.contains('http') ? endpoint : '${mBaseUrl!}$endpoint')
          .replace(queryParameters: request);
      final resp = await _client!.get(
        uri,
        headers: isEncodedHeaders ? _encodedHeaders : _headers,
      );
      if (resp.statusCode >= 200 && resp.statusCode < 205) {
        var data = jsonDecode(resp.body);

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
        message: resp.reasonPhrase,
      );
    });
  }

  static Future<ApiResponse<T>> patch<T>({
    ApiObject? request,
    required String endpoint,
    JsonModelCallback? fromJson,
    bool isEncodedHeaders = false,
  }) async {
    return _exceptionWrapper(() async {
      final uri = Uri.parse(
          endpoint.contains('http') ? endpoint : '${mBaseUrl!}$endpoint');
      final resp = await _client!.patch(
        uri,
        headers: isEncodedHeaders ? _encodedHeaders : _headers,
        body: jsonEncode(request),
      );
      if (resp.statusCode >= 200 && resp.statusCode < 205) {
        var data = jsonDecode(resp.body);

        return compute(_isolatedParser, {
          'data': data,
          'code': resp.statusCode,
          'fromJson': fromJson,
        });
      }
      return ApiResponse(
        status: 'Error',
        code: resp.statusCode,
        message: resp.reasonPhrase,
      );
    });
  }

  static Future<ApiResponse<T>> _exceptionWrapper<T>(
      Future<ApiResponse<T>> Function() apiCaller) async {
    try {
      return await apiCaller();
    } on SocketException catch (error) {
      return _throwException(error.message, 0);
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

class ApiResponse<T> {
  final String status;
  final String? message;
  final int? code;
  final T? data;

  ApiResponse({required this.status, this.message, this.code, this.data});

  @override
  String toString() {
    String str = '';
    str += 'status: $status\n';
    str += 'message: $message\n';
    str += 'code: $code\n';
    str += 'data: $data';
    return str;
  }
}

class CancelToken {
  bool isCancelled = false;
  void cancel() {
    isCancelled = true;
  }
}
