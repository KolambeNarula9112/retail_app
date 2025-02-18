import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:retailopedia/model/details_model.dart';
import 'package:retailopedia/services/details_api_services.dart';
import 'package:retailopedia/services/preference_services.dart';

class DetailsProvider extends ChangeNotifier {
  DetailsModel? _detailsModel;
  bool _isLoading = false;
  String _error = '';

  DetailsModel? get detailsModel => _detailsModel;
  bool get isLoading => _isLoading;
  String get error => _error;



  Future<void> load({required int categoryId, required int subCategoryId}) async {
    try {
      _detailsModel = null;
      _isLoading = true;
      _error = '';
      notifyListeners();

      final preference = await PreferenceServices.getUserData();
      final token = preference.token;

      final response = await DetailsAPIServices.getDetails(token: token);
      switch (response.statusCode) {
        case 200:
          final data = jsonDecode(response.body);
          _detailsModel = DetailsModel.fromJson(data);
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
}
