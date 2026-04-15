import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:odoologin/config.dart';

class ApiService {
  int? _userid;

  String? _Username;
  String? SessionId;


  final Uri jsonRpcUri;
  ApiService(this.jsonRpcUri);

  int? get UserId => _userid;

  String? get UserName => _Username;

  bool get IsAuthenticate => _userid != null;

 

  Future<int?> login(String db, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(OdooConfig.jsonRpcPath),
        headers: {"Content-Type": 'application/json'},
        body: jsonEncode({
          'jsonrpc': "2.0",
          "method": "call",
          "params": {
            "service": "common",
            "method": "login",
            "args": [db, email, password],
          },
        }),
      );

      print("response status Code ${response.statusCode} ");
      print("response body ${response.body}");

      if (response.statusCode == 200) {
        final decodedResults = jsonDecode(response.body);
        print("this is the results $decodedResults");

        final result = decodedResults["result"];
        if (result != null && result != false) {
          _userid =  result as int; // uid
          return _userid ;
        }

        return null;
      }
    } catch (e) {
      print("something went wrong  ${e}");

    }

    return null;
  }
}
