import 'package:flutter/material.dart';

class TextAlfuratAppbar extends StatelessWidget {
  const TextAlfuratAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text("الفرات", style: Theme.of(context).textTheme.titleLarge);
  }
}