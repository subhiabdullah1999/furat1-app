import 'package:flutter/material.dart';
import 'package:furat1/binding.dart';
import 'package:furat1/core/localization/localizationController.dart';
import 'package:furat1/core/localization/translation.dart';
import 'package:furat1/core/services/services.dart';
import 'package:furat1/routs.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    LocalizationController controller = Get.put(LocalizationController());
    return GetMaterialApp(
      translations: MyTranslation(),
      locale: controller.language,
      initialBinding: Binding(),
      debugShowCheckedModeBanner: false,
      title: 'Al Furat',
      theme: controller.appTheme,
      getPages: routes,
    );
  }
}
