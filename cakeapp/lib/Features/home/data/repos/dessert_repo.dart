import 'package:cakeapp/Core/network/api_service.dart';
import 'package:cakeapp/Core/network/endpoints.dart';
import 'package:cakeapp/Features/home/data/models/desset_model.dart';

class DessertRepo {
  final ApiService apiService;

  DessertRepo({required this.apiService});

  Future<List<DessetModel>> searchDesserts(String keyword) async {
    final data = await apiService.get(
      endpoint: EndPoints.searchByKeyword(keyword),
    );
    final meals = data["meals"] as List<dynamic>;
    return meals.map((json) => DessetModel.fromJson(json)).toList();
  }
}
