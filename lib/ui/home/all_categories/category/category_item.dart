import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';
import 'category.dart';

// ignore: must_be_immutable
class CategoryItem extends StatelessWidget {
  int index;
  bool isEven=false ;
  Category category;
   CategoryItem({super.key,required this.index,required this.isEven,required this.category});

  @override
  Widget build(BuildContext context) {
   index %2 == 0 ? isEven =true : isEven=false;
   var width=MediaQuery.of(context).size.width;
   var height=MediaQuery.of(context).size.height;
   LanguageProvider languageProvider=Provider.of<LanguageProvider>(context) ;


   return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
      ),
      child:Stack(
        textDirection: TextDirection.ltr,
        alignment: isEven ? Alignment.bottomRight : Alignment.bottomLeft,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(category.image,
              width: width,
              fit: BoxFit.fill,),
          ),
          Container(
            width:width*0.42 ,
            padding: EdgeInsetsDirectional.only(
              start: languageProvider.appLanguage=='en' ? isEven? width*0.03 : 0 :isEven? 0 : width*0.03
              ,
              end: languageProvider.appLanguage=='en' ? isEven? 0 :width*0.03 : isEven? width*0.03 : 0,
              // end: width*0.03,
            ),
            margin: EdgeInsets.symmetric(
             vertical: height*0.02,
              horizontal: width*0.04
            ),
            decoration: BoxDecoration(
                color: AppColors.greyColor,
                borderRadius: BorderRadius.circular(84),
            ),
            child: Row(
                textDirection:isEven ?  TextDirection.ltr :TextDirection.rtl ,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(

                    AppLocalizations.of(context)!.view_all,
                  style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: isEven? Icon(Icons.arrow_forward_ios,
                      color: Theme.of(context).cardColor,)
                        : Icon(Icons.arrow_back_ios,color:  Theme.of(context).cardColor,) ,
                  ),]
          )
          )],
      )

    );
  }
}
