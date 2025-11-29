

import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/middleware/mymiddleware.dart';
import 'package:furat1/view/screens/chooselanguage.dart';
import 'package:furat1/view/screens/confirm_code.dart';
import 'package:furat1/view/screens/home.dart';
import 'package:furat1/view/screens/login.dart';
import 'package:furat1/view/screens/sign_up.dart';
import 'package:furat1/view/screens/sign_up_user.dart';
import 'package:furat1/view/screens/sing_up_screen_tow.dart';
import 'package:furat1/view/screens/splash.dart';

import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';



List<GetPage<dynamic>>? routes = [
  // GetPage(
  //   name: "/",
  //   page: () => const Home(),
  // ),
  GetPage(
    name: "/",
    page: () => const SplashScreen(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 400)
  ),
  GetPage(
      name: AppRoutsName.choceLang,
      page: () => const ChooseLanguage(),
      middlewares: [MyMiddleWare()],
          transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
      ),
       GetPage(
    name:AppRoutsName.signUp,
    page: () => const SignUp(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.signUpTow,
    page: () => const SingUpScreenTow(),
        transition: Transition.leftToRight,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.confirmCode,
    page: () => const ConfirmCode(),
        transition: Transition.leftToRight,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.login,
    page: () => const Login(),
        transition: Transition.leftToRight,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.signUpUser,
    page: () => const SignUpUser(),
        transition: Transition.leftToRight,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name: AppRoutsName.home,
    page: () => const Home(),
  ),
 
];
