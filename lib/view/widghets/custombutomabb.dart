
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:get/get_utils/get_utils.dart';

class CustomBottomAbb extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final String iconData;
  final bool active;
  const CustomBottomAbb(
      {super.key,
      this.onPressed,
      required this.text,
      required this.iconData,
      required this.active});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconData,
            height: 20,
            width: 20,
             color:
                active == false ? AppColors.blackColor2 : AppColors.blackColor,

          ),
          Text(
            text.tr,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: active == false
                    ?AppColors.blackColor2 : AppColors.blackColor,
                fontSize: 11,
                fontWeight: FontWeight.w600),
          )
        ],
      ),
    );
  }
}
