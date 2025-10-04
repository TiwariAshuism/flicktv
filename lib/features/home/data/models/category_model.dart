import '../../domain/entities/category.dart';
import 'series_model.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.title,
    required super.series,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      title: json['title'],
      series: (json['series'] as List).map((seriesJson) => SeriesModel.fromJson(seriesJson)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'series': series.map((series) => (series as SeriesModel).toJson()).toList(),
    };
  }
}
