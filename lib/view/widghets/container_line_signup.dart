import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ContainerLineSignIn extends StatelessWidget {
  final Color? colorContainer;
  const ContainerLineSignIn({
    super.key, this.colorContainer,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
     builder: (context, sizingInformation) {
       return
       sizingInformation==DeviceScreenType.desktop?Container(
         margin: EdgeInsets.symmetric(horizontal: 3),
         height: 6,width: 120,
       decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),color: colorContainer),):
       sizingInformation.deviceScreenType==DeviceScreenType.tablet?
       Container(
         margin: EdgeInsets.symmetric(horizontal: 3),
         height: 6,width: 110,
       decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),color: colorContainer),):
       Container(
         margin: EdgeInsets.symmetric(horizontal: 3),
         height: 6,width: 100,
       decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),color: colorContainer),);
         
       
       
     },
    );
  }
}