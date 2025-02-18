import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:retailopedia/configure/helper.dart';

class DetailsAPIServices {
  static Future<Response> getDetails({required String token}) async {
    final response = await http.post(
      Uri.parse('${Helper.baseUrl}/api/retailopedia/retail-profile-detail'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(<String, dynamic>{
        'peopleId': 1,
        'categoryType': 1,
      }),
    );
    return response;
  }
}
