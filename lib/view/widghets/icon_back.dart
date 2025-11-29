import 'package:flutter/material.dart';
import 'package:furat1/controller/sign_up_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/alertdialogexitapp.dart';
import 'package:get/get.dart';

class IconBack extends StatelessWidget {
  final void Function()? ontap;
  const IconBack({
    super.key, this.ontap,
    
  });

  

  @override
  Widget build(BuildContext context) {
    // SignUpControllerImp controller = Get.put(SignUpControllerImp());

    return IconButton(onPressed: ontap, icon: Icon(Icons.arrow_forward),
    color: AppColors.blackColor,
    iconSize: 25,
    );
  }
}