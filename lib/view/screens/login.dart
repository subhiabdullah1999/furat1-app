import 'package:flutter/material.dart';
import 'package:furat1/controller/login_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/alertdialogexitapp.dart';
import 'package:furat1/view/screens/sign_up.dart';
import 'package:furat1/view/widghets/icon_back.dart';
import 'package:furat1/view/widghets/text_have_account.dart';
import 'package:furat1/view/widghets/title_signup_and_signin.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return  WillPopScope(
      onWillPop: alertDialogExitApp,
      child: SafeArea(
          child:GetBuilder<LoginControllerImp>(builder: (controller)=>
           Scaffold(
            backgroundColor: AppColors.whiteColor,
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                           flex: 3,
                          child: Container()),
                        TitleSignUpAndSignIn(titleText: "Login",),
                        Expanded(
                          flex: 2,
                          child: Container()),
                        IconBack(ontap: (){
                          alertDialogExitApp();},)
                      ],
                    ),
              
                   
      
              
                   SizedBox(height: 15,),
                   Form(child: Column(
                    children: [
                      ResponsiveTextFormFiled(textTitle: "e-mail",),
                     
                      SizedBox(height: 8,),
      
                      ResponsiveTextFormFiled(textTitle: "password",
                        suffix: IconButton(onPressed: (){controller.showPassword();},
                        icon: Icon(Icons.remove_red_eye,color:controller.isShowwPassword == false?AppColors.redcolor: AppColors.primColor,)),
                       obscureText: controller.isShowwPassword,
                    
                      ),
                     
                    
      
         
         
        
      
                      SizedBox(height: 25,),
      
                      InkwellIconButtonTraking(titleText: "Create an account",
                      colorIcon:AppColors.blackColor,
                      onTap: (){
                        controller.myServices.sharedPreferences.setString("login", "1");
                        controller.goToHomeScreen();
                      },
                      ),
                      SizedBox(height: 15,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextHaveAccount(TileText: "Dont you already have an account?",), 
                          SizedBox(width: 5,),
                          TextIconLogin(onTap: (){
                            controller.goToSinUpUser();
                           
                          },
                          textIcon: "Create a user account",
                          ),
                           TextHaveAccount(TileText: "Or",), 
                            TextIconLogin(onTap: (){
                            controller.goToSinUpMach();
                          },
                          textIcon: "Merchant account",
                          ),
      
                     
      
      
                          
                        ],
                      ),
                       SizedBox(height: 20,),
                          
      
                    ],
                   ))
                      
                  ],
                      
                ),
              ),
            ),
          )
          ),
        ),
    );
  }
}