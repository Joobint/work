import 'dart:convert';

import 'package:http/http.dart' as http;

import 'image_model.dart';

class ApiService {
  static const String apiUrl =
      'https://picsum.photos/v2/list';

  Future<List<ImageModel>> fetchImages() async {
    final response = await http.get(
      Uri.parse(apiUrl),
    );

    if (response.statusCode == 200) {
      final List jsonData =
      jsonDecode(response.body);

      return jsonData
          .map(
            (item) => ImageModel.fromJson(item),
      )
          .toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}