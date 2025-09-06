import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String _url =
      'https://raw.githubusercontent.com/devchallenges-io/curriculum/refs/heads/main/4-frontend-libaries/challenges/group_1/data/simple-coffee-listing-data.json';

  static Future<List<Post>> fetchCoffees() async {
    final url = Uri.parse(_url);

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception(
          "Failed to load data. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Error fetching data: $e");
    }
  }
}
