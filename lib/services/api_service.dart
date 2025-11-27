import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://restaurant-api.dicoding.dev';

  Future<List<dynamic>> fetchRestaurants(String query) async {
    String url = query.isEmpty || query == "Semua"
        ? '$_baseUrl/list' 
        : '$_baseUrl/search?q=$query';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['restaurants'];
    } else {
      throw Exception('Gagal load data');
    }
  }

  Future<Map<String, dynamic>> fetchDetail(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/detail/$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['restaurant'];
    } else {
      throw Exception('Gagal load detail');
    }
  }
}