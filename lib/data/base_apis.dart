import 'package:dio/dio.dart';
import 'package:knot_iq/utils/app_url.dart';

class BaseApi {
  static final BaseApi _instance = BaseApi._internal();
  static BaseApi get instance => _instance;

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: AppUrl.baseUrl,
      sendTimeout: const Duration(seconds: 120),
      connectTimeout: const Duration(seconds: 120),
      receiveTimeout: const Duration(seconds: 120),
      headers: {'Accepts': 'application/json'},
    ),
  );

  String? _authToken;

  BaseApi._internal();

  static Dio get sendRequest => _instance.dio;

  String? get authToken => _instance._authToken;

  static void setAuthToken(String? token) {
    _instance._authToken = token;
  }
}


// class BaseApi {
//   BaseApi._internal() {
//     _dio = Dio(
//       BaseOptions(
//         baseUrl: AppUrl.baseUrl,
//         sendTimeout: const Duration(seconds: 120),
//         connectTimeout: const Duration(seconds: 120),
//         receiveTimeout: const Duration(seconds: 120),
//         headers: {'Accept': 'application/json'},
//       ),
//     );

//     // Optional: Logging for production debugging
//     _dio.interceptors.add(
//       LogInterceptor(requestBody: true, responseBody: true),
//     );
//   }

//   static final BaseApi _instance = BaseApi._internal();

//   static BaseApi get instance => _instance;

//   late final Dio _dio;

//   static Dio get dio => _instance._dio;

//   String? _authToken;

//   String? get authToken => _authToken;

//   // void setAuthToken(String? token) {
//   //   _authToken = token;
//   // }
//   static void setAuthToken(String? token) {
//     _instance._authToken = token;
//   }
// }

 
