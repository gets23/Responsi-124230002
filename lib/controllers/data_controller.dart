import '../services/api_service.dart';
import '../models/resto_model.dart';

class DataController {
  final ApiService _apiService = ApiService();

  Future<List<RestoModel>> getRestaurants(String category) async {
    try {
      final rawData = await _apiService.fetchRestaurants(category);
      return rawData.map((e) => RestoModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<RestoModel> getDetail(String id) async {
    try {
      final rawData = await _apiService.fetchDetail(id);
      return RestoModel.fromJson(rawData);
    } catch (e) {
      rethrow;
    }
  }
}