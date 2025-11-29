import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:get/get.dart';

abstract class SignUpController extends GetxController {
  goBack();
  goToScreenSignUpTow();
  goToLogin();
}

class SignUpControllerImp extends SignUpController{
  @override
  goBack() {
    Get.back();
  }
  
  @override
  goToScreenSignUpTow() {
    Get.toNamed(AppRoutsName.signUpTow);
  }
   @override
  goToLogin() {
 Get.offAllNamed(AppRoutsName.login);
  }
  
}