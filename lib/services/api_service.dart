import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lab_class/models/photo.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/photos';

  // GET SINGLE PHOTO BY ID
  static Future<Photo> getPhoto(int id) async {
    final Uri url = Uri.parse('$baseUrl/$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Photo.fromJson(data);
    } else {
      throw Exception('Failed to load photo (status: ${response.statusCode})');
    }
  }
}
