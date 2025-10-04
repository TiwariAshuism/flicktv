import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/category_model.dart';

abstract class HomeLocalDataSource {
  Future<List<CategoryModel>> getCategories();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final jsonString = await rootBundle.loadString('assets/data/mock_data.json');
      final jsonData = json.decode(jsonString);
      final List<dynamic> categoriesJson = jsonData['categories'];

      return categoriesJson.map((categoryJson) => CategoryModel.fromJson(categoryJson)).toList();
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }
}
