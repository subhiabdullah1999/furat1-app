import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';

class SearchAppbar extends StatelessWidget {
  const SearchAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 30,
        width: 180,
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          color: AppColors.whiteColor5,
          borderRadius: BorderRadius.circular(25.0),
        ),
        child: TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 17),
            hintText: 'ابحث عن منتج...',
            hintStyle: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(
                    color: AppColors.gry3, fontSize: 10),
            border: InputBorder.none,
            icon: Icon(Icons.search_sharp,
                color: AppColors.gry3, size: 16),
          ),
        ),
      ),
    );
  }
}