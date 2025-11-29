import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:get/get.dart';

class TextFormFiledSignUp extends StatelessWidget {
  final String lableText;
 final Widget? suffix;
 final bool? obscureText ;
  const TextFormFiledSignUp({
    super.key, required this.lableText, this.suffix, this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      
      decoration: InputDecoration(
        suffix: suffix,
        
        label: Row(children: [
          Text(lableText.tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13)),
          Icon(Icons.star,color: AppColors.redcolor,size: 6,)
        ],),
        
        
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8)
        )
      ),
      obscureText:obscureText!
    
    );
  }
}