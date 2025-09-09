import 'package:food2/data/api/api_client.dart';
import 'package:food2/utilis/app_constants.dart';
import 'package:get/get_connect/http/src/response/response.dart';

class UserRepo{
  final ApiClient apiClient;
  UserRepo({required this.apiClient});

  Future<Response> getUserInfo() async {
   return await apiClient.getData(AppConstants.USERINFOURI);
  }

}