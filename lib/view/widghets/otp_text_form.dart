
import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:pin_code_fields/pin_code_fields.dart';


class OtpTextForm extends StatelessWidget {
  final void Function(String)? onSubmit;

  const OtpTextForm({
    super.key,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: PinCodeTextField(
        animationCurve: Curves.bounceInOut,
        scrollPadding: EdgeInsets.symmetric(horizontal: 2),
        
        appContext: context,
        length: 4, // عدد الخانات المطلوبة
        obscureText: false,
        animationType: AnimationType.fade,
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(10),
          fieldHeight: 51,
          fieldWidth: 57,
          activeFillColor: Colors.white,
          activeColor: AppColors.primColor,
          inactiveColor: AppColors.oraColor,
          selectedColor: AppColors.primColor,
        ),
        animationDuration: Duration(milliseconds: 300),
        backgroundColor: Colors.transparent,
        enableActiveFill: false,
        keyboardType: TextInputType.number,
        onCompleted: onSubmit, onChanged: (String value) {  },
      ),
    );
  }
}