import 'package:dio/dio.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';

class ApiService {
  late Dio dio;
  late CookieJar cookieJar;

  ApiService(String baseUrl) {
    cookieJar = CookieJar();
    dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(CookieManager(cookieJar));
  }

  Future<int?> login(String db, String email, String password) async {
    final response = await dio.post('/jsonrpc', data: {
      "jsonrpc": "2.0",
      "method": "call",
      "params": {
        "service": "common",
        "method": "login",
        "args": [db, email, password]
      },
      "id": 1
    });

    final result = response.data["result"];
    if (result != null && result != false) {
      return result as int; // uid
    }
    return null;
  }
}
