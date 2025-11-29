import 'package:flutter/material.dart';
import 'package:furat1/controller/confirm_code_controler.dart';
import 'package:furat1/controller/sign_up_tow_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/view/screens/sign_up.dart';
import 'package:furat1/view/widghets/container_line_signup.dart';
import 'package:furat1/view/widghets/icon_back.dart';
import 'package:furat1/view/widghets/otp_text_form.dart';
import 'package:furat1/view/widghets/text_have_account.dart';
import 'package:furat1/view/widghets/text_step_signin.dart';
import 'package:furat1/view/widghets/title_signup_and_signin.dart';
import 'package:get/get.dart';

class ConfirmCode extends StatelessWidget {
  const ConfirmCode({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ConfirmCodeControlerImp());
    return SafeArea(
        child:GetBuilder<ConfirmCodeControlerImp>(builder: (controller)=>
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
                        controller.myServices.sharedPreferences.getString("typeUser") =="1"?
                      TitleSignUpAndSignIn(titleText: "Activation code",):
                      TitleSignUpAndSignIn(titleText: "Merchant account",)
                      ,
                      Expanded(
                        flex: 2,
                        child: Container()),
                      IconBack(ontap: controller.goBack,)
                    ],
                  ),
            
                  SizedBox(height: 10,),
                   controller.myServices.sharedPreferences.getString("typeUser") =="1"?
                    Column(
                    children: [
                     
                      Text( "A four-digit code has been sent to the number.".tr, style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 13, color: AppColors.gry4
                      ),),
                      
                       Text( "+963936798549",style: Theme.of(context).textTheme.bodySmall,),
                    ],
                  ):
                  Row(
                    children: [
                     
                      TextStepSignIn(textTitle: "Step 3: Enter the activation code sent to",),
                       Text( "****377",style: Theme.of(context).textTheme.bodySmall,),
                    ],
                  ),
                  SizedBox(height: 10,),
                     controller.myServices.sharedPreferences.getString("typeUser") =="1"?SizedBox():
            
                 Row(
                   children: [
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                   ],
                 ),
                 SizedBox(height: 40,),
                  OtpTextForm(),
                  SizedBox(height: 15,),
                  Row(
                    children: [Text("Didn't receive the code?".tr, style: Theme.of(context).textTheme.bodyLarge,),
                    SizedBox(width: 1,),
                    InkWell(
                      onTap: controller.canResend
        ? () => controller.resendCode()
        : null,
                      child: Text("rebroadcast".tr,style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.red),),
                    )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     Text(
          controller.canResend
              ? "${"Time remaining".tr}: 0" // عندما ينتهي العد
              : "${"Time remaining".tr}: ${controller.countdownSeconds}", // عرض العداد
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.gry3),
        ),
                    ],
                  ),
    
                    SizedBox(height: 35,),

                    InkwellIconButtonTraking(titleText: "activation",
                   
                    onTap: (){}, colorIcon: AppColors.blackColor,
                    ),
                    
                   
                     SizedBox(height: 20,),
                        

                  ],
                 ))
                    
               
                    
              ),
            ),
          ),
        )
        ;
  }
}
