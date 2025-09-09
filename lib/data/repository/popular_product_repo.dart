import 'package:food2/data/api/api_client.dart';
import 'package:get/get.dart';

import '../../utilis/app_constants.dart';

class PopularProductRepo extends GetxService{
  final ApiClient apiClient;
  PopularProductRepo({required this. apiClient});

  Future<Response> getPopularProductList() async{
   return await apiClient.getData(AppConstants.POPULARPRODUCTURI);
  }
}