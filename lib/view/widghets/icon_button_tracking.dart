import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';

class IconButtonTarcking extends StatelessWidget {
  final String textTile;
  final Color colorIcon;
  const IconButtonTarcking({
    super.key, required this.textTile, required this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
         builder: (context, sizingInformation) {
           return
           sizingInformation==DeviceScreenType.desktop?Container(
             margin: EdgeInsets.symmetric(horizontal: 3),
             height: 70,width: 360,
           decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),color: colorIcon
           ),):
           sizingInformation.deviceScreenType==DeviceScreenType.tablet?
           Container(
             margin: EdgeInsets.symmetric(horizontal: 3),
             height: 60,width: 350,
           decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),color: colorIcon),):
           Container(
             margin: EdgeInsets.symmetric(horizontal: 3),
             height: 50,width: 340,
           decoration: BoxDecoration(borderRadius: BorderRadius.circular(8),color: colorIcon),
           child: Center(
            child: Text(textTile.tr,style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.whiteColor),),
           ),
           );
             
           
           
         },
        );
  }
}