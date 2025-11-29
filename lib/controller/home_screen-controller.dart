import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/services/services.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

abstract class HomeScreencontroller extends GetxController{
  
}

class HomeScreencontrollerImp extends HomeScreencontroller {
  MyServices myServices = Get.find();
    goToLoginScreen(){
      Get.toNamed(AppRoutsName.login);
    }

  showNotificationLogin(){
    
  }

    
}