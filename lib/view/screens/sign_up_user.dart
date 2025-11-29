import 'package:flutter/material.dart';
import 'package:furat1/controller/sign_up_user_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/validinput.dart';
import 'package:furat1/view/screens/sign_up.dart';
import 'package:furat1/view/widghets/custom_number_mobile_text_form.dart';
import 'package:furat1/view/widghets/icon_back.dart';
import 'package:furat1/view/widghets/text_have_account.dart';
import 'package:furat1/view/widghets/title_signup_and_signin.dart';
import 'package:get/get.dart';

class SignUpUser extends StatelessWidget {
  const SignUpUser({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignUpUserControllerImp());
    return SafeArea(
        child:GetBuilder<SignUpUserControllerImp>(builder: (controller)=>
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
                      TitleSignUpAndSignIn(titleText: "User account",),
                      Expanded(
                        flex: 2,
                        child: Container()),
                      IconBack(ontap: controller.goBack,)
                    ],
                  ),
            
                  SizedBox(height: 15,),
                 

            
                
                 Form(child: Column(
                  children: [
                    ResponsiveTextFormFiled(textTitle: "full name",),
                    SizedBox(height: 8,),
                    ResponsiveTextFormFiled(textTitle: "e-mail",),
                    SizedBox(height: 8,),
                      Container(
     
      width: 374,
      height: 61.68,
      decoration: BoxDecoration(color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(15)
      ),

      child:CustomNumberMobileWidget(
                              fullNumber: (val) {
                                // controller.fullphonenumber =
                                //     val!.completeNumber;
                                // print(controller.fullphonenumber);
                              },
                              valid: (valeu) {
                                return validInput(valeu!, 3, 20, "phone");
                              },
                              mycontroller: controller.phonenumber,
                              keyboardType: TextInputType.phone,
                              hintText: Row(children: [
          Text("Phone number".tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13)),
          Icon(Icons.star,color: AppColors.redcolor,size: 6,)
        ],),
                              iconData: Icons.mobile_friendly_outlined),
      
    ),
                    SizedBox(height: 8,),

                    ResponsiveTextFormFiled(textTitle: "password",
                      suffix: IconButton(onPressed: (){controller.showPassword();},
                      icon: Icon(Icons.remove_red_eye,color:controller.isShowwPassword == false?AppColors.redcolor: AppColors.primColor,)),
                     obscureText: controller.isShowwPassword,
                  
                    ),
                    SizedBox(height: 8,),
                                        ResponsiveTextFormFiled(textTitle: "Confirm password",
                      suffix: IconButton(onPressed: (){controller.showPassword();},
                      icon: Icon(Icons.remove_red_eye,color:controller.isShowwPassword == false?AppColors.redcolor: AppColors.primColor,)),
                     obscureText: controller.isShowwPassword,
                  
                    ),
                    SizedBox(height: 8,),
                    

   
    SizedBox(height: 10,),
    Row(
      children: [
        Checkbox(
          checkColor: AppColors.whiteColor,
          activeColor: AppColors.blackColor,
            value: controller.confirmPre, onChanged: (val){
          controller.confirmPrev();
          
        }),
         InkWell(
  onTap: () {},
  child: RichText(
    text: TextSpan(
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11,fontWeight: FontWeight.w300),
      children: [
        TextSpan(
          text: "By continuing, you agree to".tr,
        ),
        TextSpan(
          text: "General and Special Terms of Use.".tr,
          style: TextStyle(
            color: Colors.red,
            decoration: TextDecoration.underline,
            decorationColor: Colors.red,
          ),
        ),
      ],
    ),
  ),
),
      ],
    ),
      
    
                    SizedBox(height: 45,),

                    InkwellIconButtonTraking(titleText: "Create an account",
                    colorIcon: controller.confirmPre==true?AppColors.blackColor:AppColors.gry2,
                    onTap: (){
                      controller.confirmPre==true?controller.goToScreenConfirmCode():null;
                      controller.myServices.sharedPreferences.setString("typeUser", "1");
                    },
                    ),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextHaveAccount(TileText: "Do you already have an account?",),
                        SizedBox(width: 5,),
                        TextIconLogin(onTap: (){
                          controller.goToLogin();
                        },
                        textIcon: "Login",
                        )
                   


                        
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
      );
  }
}