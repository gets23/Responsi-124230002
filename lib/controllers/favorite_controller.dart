import '../services/hive_service.dart';

class FavoriteController {
  final HiveService _hiveService = HiveService();

  bool isFavorite(String id) {
    return _hiveService.isFavorite(id);
  }

  // Return true = Saved, false = Removed
  bool toggleFavorite(String id, Map<String, dynamic> data) {
    if (_hiveService.isFavorite(id)) {
      _hiveService.removeFavorite(id);
      return false;
    } else {
      _hiveService.addFavorite(id, data);
      return true;
    }
  }
}