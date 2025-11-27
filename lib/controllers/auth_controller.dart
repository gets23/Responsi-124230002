import '../services/hive_service.dart';
import '../services/session_service.dart';

class AuthController {
  final HiveService _hiveService = HiveService();
  final SessionService _sessionService = SessionService();

  Future<bool> login(String username, String password) async {
    if (_hiveService.checkUser(username, password)) {
       await _sessionService.saveSession(username);
       return true;
    }
    return false;
  }

  Future<void> register(String username, String password) async {
    _hiveService.saveUser(username, password);
  }

  Future<void> logout() async {
    await _sessionService.clearSession();
  }

  Future<String> getCurrentUser() async {
    return await _sessionService.getUsername() ?? "User";
  }
}