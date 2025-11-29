import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TitleSignUpAndSignIn extends StatelessWidget {
  final String titleText;
  const TitleSignUpAndSignIn({
    super.key, required this.titleText,
  });

  @override
  Widget build(BuildContext context) {
    return Text(titleText.tr,style: Theme.of(context).textTheme.titleLarge,);
  }
}