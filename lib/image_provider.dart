import 'package:flutter/material.dart';

import 'image_model.dart';
import 'api_service.dart';

class ImageProviderClass extends ChangeNotifier {
  final ApiService _apiService =
  ApiService();

  List<ImageModel> images = [];

  bool isLoading = false;

  String errorMessage = '';

  Future<void> getImages() async {
    try {
      isLoading = true;
      errorMessage = '';

      notifyListeners();

      images =
      await _apiService.fetchImages();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}