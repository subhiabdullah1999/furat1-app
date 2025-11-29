import 'dart:async';

import 'package:furat1/core/services/services.dart';
import 'package:get/get.dart';

abstract class ConfirmCodeControler extends GetxController {
   goBack();
}

class ConfirmCodeControlerImp extends ConfirmCodeControler{
  MyServices myServices = Get.find();
    int countdownSeconds = 60; // مدة العد التنازلي بالثواني
  Timer? timer; // كائن المؤقت
  bool canResend = false;
  @override
  goBack() {
    Get.back();
  }

   @override
  void dispose() {
    timer?.cancel(); // ألغِ المؤقت عند التخلص من الـ Widget لتجنب تسرب الذاكرة
    super.dispose();
  }

  void startCountdown() {
    canResend = false; // اجعل الزر غير متاح
    countdownSeconds = 60; // أعد تعيين العداد إلى القيمة الأولية

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdownSeconds > 0) {
        
          countdownSeconds--; // نقص العداد كل ثانية
        update();
      } else {
        
          canResend = true; // اجعل الزر متاحاً لإعادة الإرسال
        update();
        timer.cancel(); // أوقف المؤقت عندما يصل إلى الصفر
      }
    });
  }
 void resendCode() {
    
    print('إعادة إرسال الرمز...');
   
    startCountdown();
  }

  @override
  void onInit() {
    startCountdown();
  }
}