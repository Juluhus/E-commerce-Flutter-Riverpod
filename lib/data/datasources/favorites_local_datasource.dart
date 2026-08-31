import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

class FavoritesLocalDataSource {
  FavoritesLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  Set<String> readFavoriteIds() {
    final stored = _prefs.getStringList(AppConstants.favoritesStorageKey);
    return stored == null ? <String>{} : stored.toSet();
  }

  Future<void> writeFavoriteIds(Set<String> ids) {
    return _prefs.setStringList(
      AppConstants.favoritesStorageKey,
      ids.toList(growable: false),
    );
  }
}
