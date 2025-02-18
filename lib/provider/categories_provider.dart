import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:retailopedia/model/category_model.dart';
import 'package:retailopedia/services/category_api_services.dart';
import 'package:retailopedia/services/preference_services.dart';

class CategoryProvider extends ChangeNotifier {
  List<CategoryModel> _categories = [];
  bool _isLoading = false;
  String _error = '';

  List<CategoryModel> get categories => _categories;
  bool get isLoading => _isLoading;
  String get error => _error;

  CategoryProvider() {
    _init();
  }

  Future<void> _init() async {
    try {
      _isLoading = true;
      _error = '';
      notifyListeners();

      final preference = await PreferenceServices.getUserData();
      final token = preference.token;

      final response = await CategoryAPIServices.getCategories(token: token);
      switch (response.statusCode) {
        case 200:
          final value = jsonDecode(response.body);
          final data = value["data"] as List;
          final list = data.map((item) => CategoryModel.fromJson(item)).toList();
          _categories = list;
          break;
        case 401:
          _error = 'Session expired, please login again';
          break;
        default:
          _error = 'Internal server error ${response.statusCode}';
      }
    } on SocketException {
      _error = 'No internet connection';
    } catch (e) {
      _error = '$e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await _init();
  }
}
