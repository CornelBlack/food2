import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food2/base/custom_loader.dart';
import 'package:food2/controllers/auth_controller.dart';
import 'package:food2/controllers/user_controller.dart';
import 'package:food2/utilis/colors.dart';
import 'package:food2/widgets/account_widget.dart';
import 'package:food2/widgets/app-icon.dart';
import 'package:food2/widgets/big_text.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controllers/cart_controller.dart';
import '../../routes/route_helper.dart';
import '../../utilis/dimensions.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool _userLoggedIn = Get.find<AuthController>().userLoggedIn();

    if(_userLoggedIn){
      Get.find<UserController>().getUserInfo();
      print("User has logged in");
    }
    String open="open";
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        title: BigText(text: "Profile", size: 24, color: Colors.white,),

      ),
      body: GetBuilder<UserController>(builder: (userController){
        print("testing ${userController.userRepo.apiClient.token }");
        return _userLoggedIn?
        (open.isNotEmpty?Container(
          width: double.maxFinite,
          margin: EdgeInsets.only(top: Dimensions.height20),
          child: Column(
            children: [
              //Profile Icon
              AppIcon(icon: Icons.person,
                backgroundColor: AppColors.mainColor,
                iconColor: Colors.white,
                iconSize: Dimensions.height45+Dimensions.height30,
                size: Dimensions.height15*10,
              ),
              SizedBox(height:Dimensions.height30),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      //Name
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.person,
                          backgroundColor: AppColors.mainColor,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: userController.userModel?.name?? "No name"),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //phone
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.phone,
                          backgroundColor: AppColors.yellowColor,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: userController.userModel?.phone?? ""),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //email
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.email,
                          backgroundColor: AppColors.yellowColor,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: userController.userModel?.email ?? "Guest"),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //address
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.location_on,
                          backgroundColor: AppColors.yellowColor,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: "fill in your address"),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //messages
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.message_outlined,
                          backgroundColor: Colors.redAccent,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: "Ahmed"),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //messages
                      AccountWidget(
                        appIcon:AppIcon(icon: Icons.message_outlined,
                          backgroundColor: Colors.redAccent,
                          iconColor: Colors.white,
                          iconSize: Dimensions.height10*5/2,
                          size: Dimensions.height10*5 ,
                        ),
                        bigText: BigText(text: "Messages"),
                      ),
                      SizedBox(height:Dimensions.height20),
                      //messages
                      GestureDetector(
                        onTap: (){
                          if(Get.find<AuthController>().userLoggedIn()){
                            Get.find<AuthController>().clearSharedData();
                            Get.find<CartController>().clear();
                            Get.find<CartController>().clearCartHistory();
                            Get.offNamed(RouteHelper.getSignInPage());
                          }else{
                            print(" you logged out");
                          }
                        },
                        child: AccountWidget(
                          appIcon:AppIcon(icon: Icons.logout,
                            backgroundColor: Colors.redAccent,
                            iconColor: Colors.white,
                            iconSize: Dimensions.height10*5/2,
                            size: Dimensions.height10*5 ,
                          ),
                          bigText: BigText(text: "logout"),
                        ),
                      ),
                      SizedBox(height:Dimensions.height20),
                    ],
                  ),
                ),
              )
            ],
          ),
        ):
       // CustomLoader()

       Center() ):
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.maxFinite,
              height: Dimensions.height20*8,
              margin: EdgeInsets.only(left: Dimensions.width20,right: Dimensions.width20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radius20),
                image: DecorationImage(
                  fit: BoxFit.cover,
                    image: AssetImage("assets/image/signintocontinue.png"))
              ),
            ),
            GestureDetector(
              onTap:(){
                Get.toNamed(RouteHelper.getSignInPage());
              },
              child: Container(
                width: double.maxFinite,
                height: Dimensions.height20*8,
                margin: EdgeInsets.only(left: Dimensions.width20,right: Dimensions.width20),
                decoration: BoxDecoration(
                  color: AppColors.mainColor,
                    borderRadius: BorderRadius.circular(Dimensions.radius20),

                ),
                child: BigText(text: "sign in",color: Colors.white,size: Dimensions.font26,),
              ),
            ),
          ],
        );
      }),
    );
  }
}
