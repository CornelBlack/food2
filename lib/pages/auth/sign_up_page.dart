import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:food2/base/custom_loader.dart';
import 'package:food2/base/show_custom_snackbar.dart';
import 'package:food2/models/signup_body_model.dart';
import 'package:food2/routes/route_helper.dart';
import 'package:food2/utilis/colors.dart';
import 'package:food2/widgets/app_text_field.dart';
import 'package:food2/widgets/big_text.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controllers/auth_controller.dart';
import '../../utilis/dimensions.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    var emailController = TextEditingController();
    var passwordController = TextEditingController();
    var nameController = TextEditingController();
    var phoneController = TextEditingController();
    var signUpImages = [
      "t.png",
      "f.png",
      "g.png"
    ];
 void _registration(AuthController authController){

   String name = nameController.text.trim();
   String phone = phoneController.text.trim();
   String email = emailController.text.trim();
   String password = passwordController.text.trim();

   if(name.isEmpty){
     showCustomSnackbar("type in your name", title: "name");
   }else if(phone.isEmpty){
     showCustomSnackbar("type in your phone number", title: "Phone number");

   }else if(email.isEmpty){
     showCustomSnackbar("type in your email address", title: "Email address");

   }else if(!GetUtils.isEmail(email)){
     showCustomSnackbar("type in a valid email address", title: "Valid email address");

   }else if(password.isEmpty){
     showCustomSnackbar("type in your password", title: "password");

   }else if(password.length<6){
     showCustomSnackbar("password cannot be less than six characters", title: "password");

   }else{
     SignUpBody signUpBody = SignUpBody(name: name,
         phone: phone,
         email: email,
         password: password);
     authController.registration(signUpBody).then((status){
       if(status.isSuccess){
         print("Success registration");
         Get.offNamed(RouteHelper.getInitial());
       }else{
         showCustomSnackbar(status.message);
       }
     });
   }
 }

    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<AuthController>(builder: (_authController){
        return !_authController.isLoading?SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: Dimensions.screenHeight*0.05,),
              //App logo
              Container(
                height: Dimensions.screenHeight*0.25,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 80,
                  backgroundImage: AssetImage(
                      "assets/image/logo part 1.png"
                  ),
                ),
              ),

              //your email
              AppTextField(
                  textController: emailController,
                  hintText: "Email", icon: Icons.email),
              SizedBox(height: Dimensions.height20,),

              //your password
              AppTextField(
                  textController: passwordController,
                  hintText: "password", icon: Icons.password_sharp,isObscure:true,),
              SizedBox(height: Dimensions.height20,),

              //your name
              AppTextField(
                  textController: nameController,
                  hintText: "Name", icon: Icons.person),
              SizedBox(height: Dimensions.height20,),

              //your phone
              AppTextField(
                  textController: phoneController,
                  hintText: "Phone", icon: Icons.phone),
              SizedBox(height: Dimensions.height20+Dimensions.height20,),
              //signup button
              GestureDetector(
                onTap: (){
                  _registration(_authController);
                },
                child: Container(
                  width: Dimensions.screenWidth/2,
                  height: Dimensions.screenHeight/13,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radius30),
                    color: AppColors.mainColor,
                  ),
                  child: Center(
                    child: BigText(
                      text: "Sign Up",
                      size: Dimensions.font20+Dimensions.font20/2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: Dimensions.height10,),
              //tag line
              RichText(
                  text: TextSpan(
                    recognizer: TapGestureRecognizer()..onTap=()=>Get.back(),
                    text: "have an account already",
                    style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: Dimensions.font20
                    ),
                  )),
              SizedBox(height: Dimensions.screenHeight*0.05,),
              //Signup options
              RichText(
                  text: TextSpan(
                    text: "signup using one of the following accounts",
                    style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: Dimensions.font16
                    ),
                  )),
              Wrap(
                children: [...List.generate(
                    3, (index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: Dimensions.radius30,
                    backgroundImage: AssetImage(
                        "assets/image/"+signUpImages[index]
                    ),
                  ),
                )),
                ],
              )
            ],),
        ): const CustomLoader();
      }),
    );
  }
}
