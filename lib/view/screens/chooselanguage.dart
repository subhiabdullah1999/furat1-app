
import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:furat1/core/localization/localizationController.dart';
import 'package:furat1/view/widghets/customLanguageButton.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get/get_utils/get_utils.dart';



class ChooseLanguage extends GetView<LocalizationController> {
  const ChooseLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "langChoose".tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(
            height: 35,
          ),
          CustomLanguageButton(
            buttText: "Ar",
            onpress: () {
              controller.changeLang("ar");
               Get.offAllNamed(AppRoutsName.login);
            },
          ),
          const SizedBox(
            height: 15,
          ),
          CustomLanguageButton(
            buttText: "En",
            onpress: () {
              controller.changeLang("en");
              Get.offAllNamed(AppRoutsName.signUp);

            },
          ),
        ],
      ),
    );
  }
}
