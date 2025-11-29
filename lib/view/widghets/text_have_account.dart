import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TextHaveAccount extends StatelessWidget {
  final String TileText;
  const TextHaveAccount({
    super.key, required this.TileText,
  });

  @override
  Widget build(BuildContext context) {
    return Text(TileText.tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13),);
  }
}