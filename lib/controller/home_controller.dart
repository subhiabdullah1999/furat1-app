import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/services/services.dart';
import 'package:furat1/view/screens/cart.dart';
import 'package:furat1/view/screens/home_screen.dart';
import 'package:furat1/view/screens/profile.dart';
import 'package:furat1/view/screens/Secations.dart';
import 'package:get/get.dart';

abstract class HomeController extends GetxController {}

class HomeControllerImp extends HomeController{
  MyServices myServices = Get.find();
    int curentpage = 0;

  List<Widget> listPages = [
    const HomeScreen(),
    const Secations(),
    const Cart(),
    const Profile(),
  ];

  List titleButtomAbbar = ["home","Sections", "Cart", "Profile"];
  List<String> listIconData = [
    "assets/icons/home.svg",
    "assets/icons/Sections.svg",
    "assets/icons/cart.svg",
    "assets/icons/Profile.svg"
  ];

  @override
  changePages(int index) {
    curentpage = index;
    update();
  }
     goToLoginScreen(){
      Get.toNamed(AppRoutsName.login);
    }
}