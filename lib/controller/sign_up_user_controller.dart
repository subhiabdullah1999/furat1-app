import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/services/services.dart';
import 'package:get/get.dart';

abstract class SignUpUserController extends GetxController {
  goBack();
}

class SignUpUserControllerImp extends SignUpUserController{
  MyServices myServices =Get.find();
  late TextEditingController phonenumber;
    bool confirmPre = false;
     confirmPrev(){
    if(confirmPre== false){
      confirmPre= true;
    }else{
      confirmPre =false;
    }
    update();
  }

  bool isShowwPassword = true;
  showPassword() {
    isShowwPassword = isShowwPassword == false ? true : false;
    update();
  }
     @override
  void onInit() {
    phonenumber = TextEditingController();
    

    super.onInit();
  }
  
   @override
  goToLogin() {
 Get.offAllNamed(AppRoutsName.login);
  }
  goToScreenConfirmCode() {
    Get.toNamed(AppRoutsName.confirmCode);
  }
  @override
  goBack() {
    Get.back();
  }

}