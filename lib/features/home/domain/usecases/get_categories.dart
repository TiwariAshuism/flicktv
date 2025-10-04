import '../../../../core/usecases/usecase.dart';
import '../entities/category.dart';
import '../repositories/home_repository.dart';

class GetCategories implements UseCase<List<Category>, NoParams> {
  final HomeRepository repository;

  GetCategories(this.repository);

  @override
  Future<List<Category>> call(NoParams params) async {
    return await repository.getCategories();
  }
}
