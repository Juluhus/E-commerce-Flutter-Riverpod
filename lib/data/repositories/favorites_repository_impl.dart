import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._dataSource);

  final FavoritesLocalDataSource _dataSource;

  @override
  Future<Set<String>> loadFavoriteIds() async {
    return _dataSource.readFavoriteIds();
  }

  @override
  Future<void> saveFavoriteIds(Set<String> ids) {
    return _dataSource.writeFavoriteIds(ids);
  }
}
