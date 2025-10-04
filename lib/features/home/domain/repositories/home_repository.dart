import '../entities/category.dart';
import '../entities/series.dart';

abstract class HomeRepository {
  Future<List<Category>> getCategories();
  Future<List<Series>> getAllSeries();
}
