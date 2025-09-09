import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food2/base/no_data_page.dart';
import 'package:food2/controllers/auth_controller.dart';
import 'package:food2/controllers/cart_controller.dart';
import 'package:food2/controllers/location_controller.dart';
import 'package:food2/routes/route_helper.dart';
import 'package:food2/utilis/app_constants.dart';
import 'package:food2/utilis/colors.dart';
import 'package:food2/widgets/app-icon.dart';
import 'package:food2/widgets/big_text.dart';
import 'package:food2/widgets/small_text.dart';
import 'package:get/get.dart';

import '../../controllers/popular_product_controller.dart';
import '../../controllers/recommended_product_controller.dart';
import '../../utilis/dimensions.dart';
import '../home/main_food_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //header
          Positioned(
              top:Dimensions.height20*3,
              right:Dimensions.width20,
              left:Dimensions.width20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap:(){
                  Get.toNamed(RouteHelper.getInitial());
                },
                child: AppIcon(icon: Icons.arrow_back_ios,
                iconColor: Colors.white,
                backgroundColor: AppColors.mainColor,
                iconSize:Dimensions.iconSize24,),
              ),

              SizedBox(width:Dimensions.width20*5),
              GestureDetector(
                onTap: (){
                  Get.toNamed(RouteHelper.getInitial());
                },
                child: AppIcon(icon: Icons.home_outlined,
                  iconColor: Colors.white,
                  backgroundColor: AppColors.mainColor,
                  iconSize:Dimensions.iconSize24,),
              ),

              GestureDetector(
                onTap:(){
                  Get.toNamed(RouteHelper.getCartPage());
                },
                child: AppIcon(icon: Icons.shopping_cart,
                  iconColor: Colors.white,
                  backgroundColor: AppColors.mainColor,
                  iconSize:Dimensions.iconSize24,),
              ),
            ],
          )),
          //body
         GetBuilder<CartController>(builder: (_cartController){
           return _cartController.getItems.length>0? Positioned(
             top: Dimensions.height20*5,
             right: Dimensions.width20,
             left:Dimensions.width20,
             bottom: 0,
             child: Container(
                 margin: EdgeInsets.only(top: Dimensions.height15),
                 //color:Colors.red,
                 child: MediaQuery.removePadding(
                   context: context,
                   removeTop: true,
                   child: GetBuilder<CartController>(builder:(cartController){
                     var _cartList = cartController.getItems;
                     return ListView.builder(
                         itemCount: _cartList.length,
                         itemBuilder: (_,index){
                           return Container(
                             height: Dimensions.height20*5,
                             width: double.maxFinite,
                             child: Container(
                               child: Row(
                                 children: [
                                   GestureDetector(
                                     onTap: (){
                                       var popularIndex=Get.find<PopularProductController>()
                                           .popularProductList
                                           .indexOf(_cartList[index].product!);
                                       if(popularIndex>=0){
                                         Get.toNamed(RouteHelper.getPopularFood(popularIndex,"home"));
                                       }else{
                                         var recommendedIndex =Get.find<RecommendedProductController>()
                                             .recommendedProductList
                                             .indexOf(_cartList[index].product!);
                                         if(recommendedIndex<0){
                                           Get.snackbar("History product", "product review is not available for History products",
                                             backgroundColor: AppColors.mainColor,
                                             colorText: Colors.white,
                                           );
                                         }else{
                                           Get.toNamed(RouteHelper.getRecommendedFood(recommendedIndex, "cartpage"));
                                         }
                                       }
                                     },
                                     child: Container(
                                       width: Dimensions.height20*5,
                                       height: Dimensions.height20*5,
                                       margin: EdgeInsets.only(bottom: Dimensions.height10),
                                       decoration: BoxDecoration(
                                           image: DecorationImage(
                                               fit: BoxFit.cover,
                                               image: NetworkImage(AppConstants.BASEURL+AppConstants.UPLOADURL+cartController.getItems[index].img!)),
                                           borderRadius: BorderRadius.circular(Dimensions.radius20),
                                           color: Colors.white
                                       ),

                                     ),
                                   ),

                                   SizedBox(width: Dimensions.width10,),
                                   Expanded(child: Container(
                                     height: Dimensions.height20*5,
                                     child: Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                       children: [
                                         BigText(text: cartController.getItems[index].name!,color: Colors.black54,),
                                         SmallText(text: "Spicy",),
                                         Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                           children: [
                                             BigText(text: cartController.getItems[index].price.toString(),color: Colors.redAccent,),
                                             Container(
                                               padding: EdgeInsets.only(top: Dimensions.height10,bottom: Dimensions.height10,right: Dimensions.width10,left: Dimensions.width10),
                                               decoration: BoxDecoration(
                                                   borderRadius: BorderRadius.circular(Dimensions.radius20),
                                                   color: Colors.white
                                               ),
                                               child: Row(
                                                 children: [
                                                   GestureDetector(
                                                       onTap: (){
                                                         cartController.addItem(_cartList[index].product!, -1);
                                                       },
                                                       child: Icon(Icons.remove,color: AppColors.signColor,)),
                                                   SizedBox(width: Dimensions.width10/2,),
                                                   BigText(text: _cartList[index].quantity.toString()),//popularProduct.InCartItems.toString()),
                                                   SizedBox(width: Dimensions.width10/2,),
                                                   GestureDetector(
                                                       onTap: (){
                                                         cartController.addItem(_cartList[index].product!, 1);
                                                       },
                                                       child: Icon(Icons.add,color: AppColors.signColor,))
                                                 ],
                                               ),
                                             ),

                                           ],
                                         )
                                       ],
                                     ),
                                   ),)
                                 ],
                               ),
                             ),

                           );
                         }
                     );
                   }),
                 )),
           ): NoDataPage(text: "Your cart is empty!");
         })

        ],
      ),
        bottomNavigationBar: GetBuilder<CartController>(builder: (cartController){
      return  Container(
        height: Dimensions.bottomHeightBar,
        padding: EdgeInsets.only(top: Dimensions.height30,bottom: Dimensions.height30,left: Dimensions.width20,right: Dimensions.width20),
        decoration: BoxDecoration(
            color: AppColors.buttonBackgroundColor,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Dimensions.radius20*2),
                topRight: Radius.circular(Dimensions.radius20*2)
            )
        ),
        child:  cartController.getItems.length>0?Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.only(top: Dimensions.height20,bottom: Dimensions.height20,right: Dimensions.width20,left: Dimensions.width20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radius20),
                  color: Colors.white
              ),
              child: Row(
                children: [

                  SizedBox(width: Dimensions.width10/2,),
                  BigText(text: "\$" +cartController.totalAmount.toString()),
                  SizedBox(width: Dimensions.width10/2,),
                ],
              ),
            ),
            GestureDetector(
              onTap: (){
                if(Get.find<AuthController>().userLoggedIn()){
                  print("login");

                  if(Get.find<LocationController>().addressList.isEmpty){
                    Get.toNamed(RouteHelper.getAddressPage());
                  }
                }else{
                  Get.toNamed(RouteHelper.getSignInPage());
                }
              },
              child: Container(
                padding: EdgeInsets.only(top: Dimensions.height20,bottom: Dimensions.height20,right: Dimensions.width20,left: Dimensions.width20),

                child: BigText(text: "Check out",color: Colors.white,),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radius20),
                  color: AppColors.mainColor,
                ),
              ),
            )
          ],
        ):Container(),
      );
    },),
    );
  }
}
