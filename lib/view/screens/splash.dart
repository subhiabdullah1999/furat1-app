import 'dart:async';



import 'package:flutter/material.dart';
import 'package:furat1/core/class/loading.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/constans/appimage.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double sizefont = 0.0;

  Timer() {
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        sizefont = 30;
      });
    });
  }

  timerSplash() {
    Future.delayed(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutsName.home);
    });
  }

  @override
  void initState() {
    timerSplash();
    Timer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double hight = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Center(
            //   child: SizedBox(
            //       height: 150,
            //       width: 150,
            //       child: Image.asset(
            //         AppImages.splash,
            //         width: width,
            //         height: hight,
            //         fit: BoxFit.cover,
            //       )),
            // ),
            Text(""),
            const Loading()
          ],
        ),
      ),
    );
  }
}
