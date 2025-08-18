// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class DrawerItem extends StatelessWidget {
  IconData? icon ;
  String text;

   DrawerItem({super.key,required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;

    return   Row(
      children: [
        Icon(icon,color: AppColors.whiteColor,size: 30,),
        SizedBox(width: width*0.04,),
        Text(text,
          style: AppStyles.bold20white,
        )
      ],
    );
  }
}
