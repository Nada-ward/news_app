import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';

// ignore: must_be_immutable
class CustomWidget extends StatelessWidget {
  String text;
  void Function()? onTap ;
   CustomWidget({super.key,required this.text,required this.onTap});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height*0.02,
          horizontal: width*0.03
        ),
        padding: EdgeInsets.symmetric(
          vertical: height*0.01,
          horizontal: width*0.04
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.whiteColor,
            width: 1
          )
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text,
            style: AppStyles.medium20White,
            ),
            Icon(Icons.arrow_drop_down_sharp,size: 30,color: AppColors.whiteColor,)
          ],
        )
      ),
    );
      }
}
