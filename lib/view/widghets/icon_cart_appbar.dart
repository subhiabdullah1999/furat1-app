import 'package:flutter/material.dart';

class IconCartAppbar extends StatelessWidget {
  const IconCartAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Image.asset(
        'assets/images/cartHome.png',
        width: 19,
        height: 25,
      ),
    );
  }
}
