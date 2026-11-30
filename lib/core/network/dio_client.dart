import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_clean_starter/features/news/data/datasources/news_endpoint.dart';

import '../error/exceptions.dart';

class DioClient {
  DioClient({
    String? baseUrl,
    Duration connectTimeout = const Duration(seconds: 15),
    Duration receiveTimeout = const Duration(seconds: 15),
    Map<String, dynamic>? headers,
    bool enableLogging = kDebugMode,
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl ?? ApiEndpoints.baseUrl,
               connectTimeout: connectTimeout,
               receiveTimeout: receiveTimeout,
               responseType: ResponseType.json,
               headers: {
                Headers.contentTypeHeader: Headers.jsonContentType,
                 Headers.acceptHeader: Headers.jsonContentType,
                 ...?headers,
               },
             ),
           ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters['apiKey'] = ApiEndpoints.apiKey;

          // مهم للويب
          options.headers.remove(Headers.contentTypeHeader);

          handler.next(options);
        },
      ),
    );

    if (enableLogging) {
      _dio.interceptors.add(_LoggingInterceptor());
    }
  }

  final Dio _dio;

  Dio get dio => _dio;

  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return const NetworkException();
    } else if (e.response != null) {
      return ServerException(
        message: e.response?.data['message'] ?? 'Server Error',
        statusCode: e.response?.statusCode,
      );
    } else {
      return const ServerException(
        message: 'Unexpected Error Occurred',
      );
    }
  }

  Future<Response<T>> get<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
}

class _LoggingInterceptor extends Interceptor {
  static const String _logName = 'DioClient';

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    developer.log(
      '--> ${options.method} ${options.uri}',
      name: _logName,
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    developer.log(
      '<-- ${response.statusCode} '
      '${response.requestOptions.method} '
      '${response.requestOptions.uri}',
      name: _logName,
    );
    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    developer.log(
      '<-- ERROR [${err.response?.statusCode ?? err.type.name}] '
      '${err.requestOptions.method} '
      '${err.requestOptions.uri}: ${err.message}',
      name: _logName,
      error: err,
    );
    handler.next(err);
  }
}