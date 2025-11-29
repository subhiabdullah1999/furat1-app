import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:responsive_builder/responsive_builder.dart';


class CustomNumberMobileWidget extends StatelessWidget {
  final Widget? hintText;
  final IconData? iconData;
  final IconData? suffixicon;
  final String? codeCuntry;

  final TextInputType? keyboardType;
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;
  final void Function()? ontapIcon;

  final bool? obsc;

  final void Function(PhoneNumber?)? fullNumber;

  const CustomNumberMobileWidget(
      {super.key,
      this.hintText,
      this.iconData,
      this.keyboardType,
      required this.mycontroller,
      required this.valid,
      this.obsc,
      this.ontapIcon,
      this.suffixicon,
      this.codeCuntry,
      required this.fullNumber});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation){
        return
        sizingInformation==DeviceScreenType.desktop?  SizedBox(
        height: 50,
        width: 340,
        child: IntlPhoneField(
        style: TextStyle(color: AppColors.blackColor,fontSize: 13),
        
        disableLengthCheck: true,
        onChanged: fullNumber,
        initialCountryCode: "SY",
        cursorColor: AppColors.primColor,
        obscureText: obsc == null || obsc == false ? false : true,
        // validator: valid,
        controller: mycontroller,
        // keyboardType: keyboardType,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          
          label: hintText,
          hintStyle: TextStyle(fontSize: 13, color: AppColors.blackColor),
          suffixIcon: InkWell(
            onTap: ontapIcon,
            child: Icon(suffixicon),
          ),
          suffixIconColor: obsc == false ? AppColors.redcolor : AppColors.gry2,
          prefixIcon: InkWell(
            child: Icon(
              iconData,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          // contentPadding:
          //     const EdgeInsets.symmetric(vertical: 17.5, horizontal: 5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: AppColors.whiteColor,
          
        ),
      ),
      ):sizingInformation==DeviceScreenType.tablet?   SizedBox(
        height: 50,
        width: 340,
        child: IntlPhoneField(
        style: TextStyle(color: AppColors.blackColor,fontSize: 13),
        
        disableLengthCheck: true,
        onChanged: fullNumber,
        initialCountryCode: "SY",
        cursorColor: AppColors.primColor,
        obscureText: obsc == null || obsc == false ? false : true,
        // validator: valid,
        controller: mycontroller,
        // keyboardType: keyboardType,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          
          label: hintText,
          hintStyle: TextStyle(fontSize: 13, color: AppColors.blackColor),
          suffixIcon: InkWell(
            onTap: ontapIcon,
            child: Icon(suffixicon),
          ),
          suffixIconColor: obsc == false ? AppColors.redcolor : AppColors.gry2,
          prefixIcon: InkWell(
            child: Icon(
              iconData,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          // contentPadding:
          //     const EdgeInsets.symmetric(vertical: 17.5, horizontal: 5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: AppColors.whiteColor,
          
        ),
      ),
      ): SizedBox(
        height: 50,
        width: 340,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: IntlPhoneField(
          style: TextStyle(color: AppColors.blackColor,fontSize: 13),
          
          
          disableLengthCheck: true,
          onChanged: fullNumber,
          initialCountryCode: "SY",
          cursorColor: AppColors.primColor,
          obscureText: obsc == null || obsc == false ? false : true,
          // validator: valid,
          controller: mycontroller,
          // keyboardType: keyboardType,
          textAlign: TextAlign.start,
          
          decoration: InputDecoration(
            
            label: hintText,
            
            hintStyle: TextStyle(fontSize: 13, color: AppColors.blackColor),
            suffixIcon: InkWell(
              onTap: ontapIcon,
              child: Icon(suffixicon),
            ),
            suffixIconColor: obsc == false ? AppColors.redcolor : AppColors.gry2,
            prefixIcon: InkWell(
              child: Icon(
                iconData,
              ),
            ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            // contentPadding:
            //     const EdgeInsets.symmetric(vertical: 17.5, horizontal: 5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: AppColors.whiteColor,
            
          ),
                ),
        ),
      );
      }
      
    );
    //
  }
}