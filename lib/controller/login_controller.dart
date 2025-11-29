import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/services/services.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  goBack();
  goToSinUpMach();
  goToSinUpUser();
  goToHomeScreen();
}

class LoginControllerImp extends LoginController{
  MyServices myServices = Get.find();
   @override
  goBack() {
    Get.back();
  }
   bool isShowwPassword = true;
  showPassword() {
    isShowwPassword = isShowwPassword == false ? true : false;
    update();
  }
  
  @override
  goToSinUpMach() {
    Get.toNamed(AppRoutsName.signUp);
  }
  @override
  goToSinUpUser() {
    Get.toNamed(AppRoutsName.signUpUser);
  }
  
  @override
  goToHomeScreen() {
    Get.offAllNamed(AppRoutsName.home);
  }
  
}