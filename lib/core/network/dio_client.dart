import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shartflix/core/constants/app_constants.dart';
import '../storage/token_storage.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:path_provider/path_provider.dart';

class DioClient {
  late final Dio dio;
  final TokenStorage tokenStorage;

  DioClient(this.tokenStorage) {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
        validateStatus: (status) {
          return status != null && status < 500;
        },
      ),
    );
    if (kIsWeb) {
      // Web’de çerez göndermeyeceksen
    }

    // Add critical interceptors synchronously so they apply to ALL requests
    _addAuthAndLogInterceptors();

    // Setup cookie manager asynchronously (non-critical)
    _setupCookieManager();
  }

  void _addAuthAndLogInterceptors() {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Token varsa Authorization header'ı ekle
        final token = await tokenStorage.accessToken;
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        // ignore: avoid_print
        print('[DioClient] onRequest → url=${options.uri} hasToken=${token != null && token.isNotEmpty}');
        return handler.next(options);
      },
      onResponse: (response, handler) async {
        // Login/Register response'larında token'ı kaydet
        if (response.requestOptions.path.contains('/login') || 
            response.requestOptions.path.contains('/register')) {
          if (response.statusCode == 200) {
            // Response'dan token'ı al
            final body = response.data;
            if (body is Map<String, dynamic>) {
              final data = body['data'];
              if (data is Map<String, dynamic>) {
                final token = data['token'];
                if (token is String && token.isNotEmpty) {
                  await tokenStorage.saveTokens(access: token);
                }
              }
            }
          }
        }
        return handler.next(response);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // Unauthorized - token'ı temizle
          await tokenStorage.clear();
        }
        return handler.next(error);
      },
    ));

    // Log interceptor
    dio.interceptors.add(LogInterceptor(
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
    ));
  }

  Future<void> _setupCookieManager() async {
    if (!kIsWeb) {
      final CookieJar cookieJar = await _getCookieJar();
      dio.interceptors.add(CookieManager(cookieJar));
    }
  }

  Future<CookieJar> _getCookieJar() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final cookiePath = '${appDocDir.path}/.cookies/';
    return PersistCookieJar(storage: FileStorage(cookiePath));
  }
}
