import 'package:flutter/material.dart';
import 'package:furat1/controller/sign_up_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/alertdialogexitapp.dart';
import 'package:furat1/view/widghets/container_line_signup.dart';
import 'package:furat1/view/widghets/icon_back.dart';
import 'package:furat1/view/widghets/icon_button_tracking.dart';
import 'package:furat1/view/widghets/text_form_filed_signup.dart';
import 'package:furat1/view/widghets/text_have_account.dart';
import 'package:furat1/view/widghets/text_step_signin.dart';
import 'package:furat1/view/widghets/title_signup_and_signin.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpControllerImp controller = Get.put(SignUpControllerImp());
    return 

      
       SafeArea(
        child: Scaffold(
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
                      TitleSignUpAndSignIn(titleText: "Merchant account",),
                      Expanded(
                        flex: 2,
                        child: Container()),
                      IconBack(ontap: (){controller.goBack();})
                    ],
                  ),
            
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      TextStepSignIn(textTitle: "Step 1: Enter your basic information.",),
                    ],
                  ),
                  SizedBox(height: 10,),

            
                 Row(
                   children: [
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.gry,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.gry,
                     ),
                   ],
                 ),
                 SizedBox(height: 15,),
                 Form(child: Column(
                  children: [
                    ResponsiveTextFormFiled(textTitle: "full name",),
                    SizedBox(height: 8,),
                    ResponsiveTextFormFiled(textTitle: "Store name",),
                    SizedBox(height: 8,),

                    ResponsiveTextFormFiled(textTitle: "Country",),
                    SizedBox(height: 8,),

                    ResponsiveTextFormFiled(textTitle: "City",),
                    SizedBox(height: 8,),
                    ResponsiveTextFormFiled(textTitle: "the address",),
                    SizedBox(height: 8,),
                    ResponsiveTextFormFiled(textTitle: "zip code",),
                    SizedBox(height: 25,),

                    InkwellIconButtonTraking(
                      onTap: (){controller.goToScreenSignUpTow();},
                      titleText: "tracking",
                      colorIcon: AppColors.blackColor,
                    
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
        ),
      )
    ;
  }
}

class TextIconLogin extends StatelessWidget {
  final void Function()? onTap;
  final String textIcon;
  const TextIconLogin({
    super.key, this.onTap, required this.textIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(textIcon.tr, style: Theme.of(context).textTheme.titleLarge!.copyWith(decoration: TextDecoration.underline,
      decorationColor: AppColors.blackColor,
      decorationThickness: 1,
      height: 2,
      textBaseline: TextBaseline.alphabetic,
      fontSize: 13
      ),),
    );
  }
}



class InkwellIconButtonTraking extends StatelessWidget {
  final String titleText;
   final void Function() onTap;
   final Color colorIcon;
  const InkwellIconButtonTraking({
    super.key, required this.titleText,required this.onTap, required this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child:
      IconButtonTarcking(textTile: titleText,colorIcon:colorIcon 
      ,)
    );
  }
}



class ResponsiveTextFormFiled extends StatelessWidget {
    final String textTitle;
    final Widget? suffix;
    final bool? obscureText ;
   
   
   

  const ResponsiveTextFormFiled({
    super.key, required this.textTitle, this.suffix, this.obscureText, 
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation){
        return
        sizingInformation==DeviceScreenType.desktop? SizedBox(
        height: 50,
        width: 340,
        child: TextFormFiledSignUp(lableText: textTitle,),
      ):sizingInformation==DeviceScreenType.tablet?  SizedBox(
        height: 50,
        width: 340,
        child: TextFormFiledSignUp(lableText: textTitle,),
      ): SizedBox(
        height: 50,
        width: 340,
        child: TextFormFiledSignUp(lableText: textTitle,
        suffix:suffix ,
        obscureText: obscureText == null || obscureText == false ? false : true,
        
        ),
      );
      }
      
    );
  }
}









