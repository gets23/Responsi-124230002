import 'package:hive/hive.dart';

class HiveService {
  final Box _userBox = Hive.box('userBox');
  final Box _favBox = Hive.box('favoriteBox');

  void saveUser(String username, String password) {
    _userBox.put(username, password);
  }

  bool checkUser(String username, String password) {
    if (_userBox.containsKey(username)) {
      return _userBox.get(username) == password;
    }
    return false;
  }

  bool isFavorite(String id) => _favBox.containsKey(id);
  void addFavorite(String id, Map<String, dynamic> data) => _favBox.put(id, data);
  void removeFavorite(String id) => _favBox.delete(id);
  
  List<dynamic> getAllFavorites() => _favBox.values.toList();
}