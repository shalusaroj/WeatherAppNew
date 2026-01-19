import 'package:dio/dio.dart';

import '../utils/env_helper.dart';

class DioClient {
  static Dio create() {
    return Dio(
      BaseOptions(
        baseUrl: Env.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }
}
