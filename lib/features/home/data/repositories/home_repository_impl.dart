import '../../domain/entities/category.dart';
import '../../domain/entities/series.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Category>> getCategories() async {
    return await localDataSource.getCategories();
  }

  @override
  Future<List<Series>> getAllSeries() async {
    final categories = await localDataSource.getCategories();
    final allSeries = <Series>[];

    for (final category in categories) {
      allSeries.addAll(category.series);
    }

    return allSeries;
  }
}
