import 'package:food2/data/api/api_client.dart';
import 'package:get/get.dart';

import '../../utilis/app_constants.dart';

class RecommendedProductRepo extends GetxService{
  final ApiClient apiClient;
  RecommendedProductRepo({required this. apiClient});

  Future<Response> getRecommendedProductList() async{
    return await apiClient.getData(AppConstants.RECOMMENDEDPRODUCTURI);
  }
}