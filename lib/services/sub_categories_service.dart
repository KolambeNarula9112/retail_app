import 'package:http/http.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:http/http.dart' as http;

class SubCategoryAPIServices {
  static final baseUrl = Helper.baseUrl;

  static Future<Response> getSubCategories() async {
    final url = Uri.parse('$baseUrl/api/People/Categoryes');
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );
    return response;
  }
}
