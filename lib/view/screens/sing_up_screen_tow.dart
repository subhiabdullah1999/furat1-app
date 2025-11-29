import 'package:flutter/material.dart';
import 'package:furat1/controller/sign_up_controller.dart';
import 'package:furat1/controller/sign_up_tow_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/validinput.dart';
import 'package:furat1/view/screens/sign_up.dart';
import 'package:furat1/view/widghets/container_line_signup.dart';
import 'package:furat1/view/widghets/custom_number_mobile_text_form.dart';
import 'package:furat1/view/widghets/icon_back.dart';
import 'package:furat1/view/widghets/text_have_account.dart';
import 'package:furat1/view/widghets/text_step_signin.dart';
import 'package:furat1/view/widghets/title_signup_and_signin.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SingUpScreenTow extends StatelessWidget {
  const SingUpScreenTow({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignUpTowControllerImp());
    return SafeArea(
        child:GetBuilder<SignUpTowControllerImp>(builder: (controller)=>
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
                      TitleSignUpAndSignIn(titleText: "Merchant account",),
                      Expanded(
                        flex: 2,
                        child: Container()),
                      IconBack(ontap: controller.goBack,)
                    ],
                  ),
            
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      TextStepSignIn(textTitle: "Step 2: Enter your account information.",),
                    ],
                  ),
                  SizedBox(height: 10,),

            
                 Row(
                   children: [
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.blackColor,
                     ),
                     ContainerLineSignIn(
                      colorContainer: AppColors.gry,
                     ),
                   ],
                 ),
                 SizedBox(height: 15,),
                 Form(child: Column(
                  children: [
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
                     ResponsiveBuilder(
      builder: (context, sizingInformation){
        return
        sizingInformation==DeviceScreenType.desktop?
         InkWell(
          onTap: (){
            controller.showImagePickerDialog(context);
          },
           child: SizedBox(
                   height: 50,
                   width: 340,
                   child:   TextFormField(
            onTap: (){controller.showImagePickerDialog(context);},
            readOnly: true,
            enabled: false,
            
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            decoration: InputDecoration(
               suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the commercial register".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            // borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
                   )),
         ):sizingInformation==DeviceScreenType.tablet?  InkWell(
          onTap: (){
            controller.showImagePickerDialog(context);
          },
          child: SizedBox(
          height: 50,
          width: 340,
          child:  TextFormField(
            onTap: (){controller.showImagePickerDialog(context);},
            readOnly: true,
            enabled: false,
            
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            decoration: InputDecoration(
               suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the commercial register".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            // borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
          )),
        ): InkWell(
          onTap: (){
            controller.showImagePickerDialog(context);
          },
          child: SizedBox(
          height: 50,
          width: 340,
          child: TextFormField(
            onTap: (){},
            readOnly: true,
            enabled: false,
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            
            decoration: InputDecoration(
               suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the commercial register".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            // borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
          )
                ),
        );
      }
      
    ),

    SizedBox(height: 8,),

     ResponsiveBuilder(
      builder: (context, sizingInformation){
        return
        sizingInformation==DeviceScreenType.desktop?
         InkWell(
          onTap: (){
            controller.showImagePickerDialog(context);
          },
           child: SizedBox(
                   height: 50,
                   width: 340,
                   child:   TextFormField(
            onTap: (){controller.showImagePickerDialog(context);},
            readOnly: true,
            enabled: false,
            
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            decoration: InputDecoration(
               suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the commercial register".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
                   )),
         ):sizingInformation==DeviceScreenType.tablet? 
          InkWell(
            onTap: (){
              controller.showImagePickerDialog(context);
            },
            child: SizedBox(
                    height: 50,
                    width: 340,
                    child:  TextFormField(
            onTap: (){controller.showImagePickerDialog(context);},
            readOnly: true,
            enabled: false,
            
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            decoration: InputDecoration(
                suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the commercial register".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
                    )),
          ): InkWell(
            onTap: (){
              controller.showImagePickerDialog(context);
            },
            child: SizedBox(
                    height: 50,
                    width: 340,
                    child: TextFormField(
            onTap: (){controller.showImagePickerDialog(context);},
            readOnly: true,
            enabled: false,
            
            style: TextStyle(color: AppColors.blackColor),
            cursorHeight: 20,
            
            decoration: InputDecoration(
            
              suffixIcon: Container(
                margin: EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: AppColors.gry2,
                borderRadius: BorderRadius.circular(6)
                ),
                child: Center(
                  child: Icon(Icons.download, size: 12,color: AppColors.whiteColor,),
                ),

              ),
              label:controller.selectedImage.value==null?Row(children: [
                Text( "Download the tax certificate".tr),
                Text("(if any)".tr,style: TextStyle(color: Colors.red,fontSize: 12))
              ],):Text(controller.selectedImage.value!.path.toString(),),
              hintStyle: TextStyle(fontSize: 16,),
              fillColor: AppColors.whiteColor,filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            
            // borderSide: BorderSide(color: AppColors.bluacc,width: 1),
            
            
            ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            
            
            
            ),
            
            
                    )
                  ),
          );
      }
      
    ),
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
      
    
                    SizedBox(height: 25,),

                    InkwellIconButtonTraking(titleText: "Create an account",
                    colorIcon: controller.confirmPre==true?AppColors.blackColor:AppColors.gry2,
                    onTap: (){
                      controller.confirmPre==true?controller.goToScreenConfirmCode():null;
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