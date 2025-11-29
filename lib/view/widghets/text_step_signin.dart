import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TextStepSignIn extends StatelessWidget {
  final String textTitle;
  const TextStepSignIn({
    super.key, required this.textTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(textTitle.tr,style: Theme.of(context).textTheme.bodyMedium,);
  }
}