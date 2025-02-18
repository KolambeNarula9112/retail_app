import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:retailopedia/configure/helper.dart';

class CategoryAPIServices {
  static Future<Response> getCategories({required String token}) async {
    final response = await http.get(
      Uri.parse('${Helper.baseUrl}/api/retailopedia/category'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    return response;
  }
}
