import '../../features/home/data/datasources/home_local_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/usecases/get_categories.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
import '../../features/video_player/presentation/bloc/video_player_bloc.dart';

class DependencyContainer {
  late final HomeLocalDataSource _homeLocalDataSource;

  late final HomeRepository _homeRepository;

  late final GetCategories _getCategories;

  late final HomeBloc _homeBloc;

  late final VideoPlayerBloc _videoPlayerBloc;

  DependencyContainer() {
    _setupDependencies();
  }

  void _setupDependencies() {
    _homeLocalDataSource = HomeLocalDataSourceImpl();

    _homeRepository = HomeRepositoryImpl(localDataSource: _homeLocalDataSource);

    _getCategories = GetCategories(_homeRepository);

    _homeBloc = HomeBloc(getCategories: _getCategories);

    _videoPlayerBloc = VideoPlayerBloc();
  }

  HomeBloc get homeBloc => _homeBloc;
  VideoPlayerBloc get videoPlayerBloc => _videoPlayerBloc;
  HomeRepository get homeRepository => _homeRepository;
  GetCategories get getCategories => _getCategories;
}
