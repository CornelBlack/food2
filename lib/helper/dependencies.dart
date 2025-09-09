import 'package:food2/controllers/auth_controller.dart';
import 'package:food2/controllers/cart_controller.dart';
import 'package:food2/controllers/location_controller.dart';
import 'package:food2/controllers/user_controller.dart';
import 'package:food2/data/api/api_client.dart';
import 'package:food2/data/repository/auth_repo.dart';
import 'package:food2/data/repository/cart_repo.dart';
import 'package:food2/data/repository/popular_product_repo.dart';
import 'package:food2/data/repository/user_repo.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../controllers/popular_product_controller.dart';
import '../controllers/recommended_product_controller.dart';
import '../data/repository/location_repo.dart';
import '../data/repository/recommended_product_repo.dart';
import '../utilis/app_constants.dart';

Future<void> init()async {
 final sharedPreferences = await SharedPreferences.getInstance();
 
 Get.lazyPut(()=> sharedPreferences);
//apiClient
 Get.lazyPut(()=>ApiClient(appBaseUrl:AppConstants.BASEURL, sharedPreferences:Get.find()));
 Get.lazyPut(()=>AuthRepo(apiClient: Get.find(), sharedPreferences: Get.find()) );
 Get.lazyPut(()=>UserRepo(apiClient: Get.find()));
 Get.lazyPut(() => LocationRepo(apiClient: Get.find(), sharedPreferences:Get.find()));


 //Repos
 Get.lazyPut(()=>PopularProductRepo(apiClient: Get.find()));
 Get.lazyPut(()=>RecommendedProductRepo(apiClient: Get.find()));
 Get.lazyPut(()=>CartRepo(sharedPreferences: Get.find()));

 //controllers
 Get.lazyPut(() =>AuthController(authRepo:Get.find()));
 Get.lazyPut(() =>UserController(userRepo:Get.find()));
 Get.lazyPut(()=>PopularProductController(popularProductRepo: Get.find()));
 Get.lazyPut(()=>RecommendedProductController(recommendedProductRepo: Get.find()));
 Get.lazyPut(()=>CartController(cartRepo: Get.find()));
 Get.lazyPut(()=>LocationController(locationRepo: Get.find()));

}