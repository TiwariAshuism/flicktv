import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_categories.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCategories getCategories;

  HomeBloc({required this.getCategories}) : super(HomeInitial()) {
    on<LoadCategories>(_onLoadCategories);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final categories = await getCategories(const NoParams());
      emit(HomeLoaded(categories: categories));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
