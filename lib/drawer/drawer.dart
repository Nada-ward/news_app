import 'package:flutter/material.dart';
import 'package:news_app/drawer/widgets/language_bottom_sheet.dart';
import 'package:news_app/drawer/widgets/theme_bottom_sheet.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import 'custom_widget.dart';
import 'drawer_item.dart';

typedef OnGoHomeClick =void Function();
// ignore: must_be_immutable
class DrawerWidget extends StatefulWidget {
   DrawerWidget({super.key,required this.onGoHomeClick});
   OnGoHomeClick onGoHomeClick;
  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context) ;
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context) ;

    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          color: AppColors.whiteColor,
          height:height*0.19 ,
          width: double.infinity,
          child: Text('News App',style: AppStyles.bold24black),
        ),
        SizedBox(height: height*0.02,),
       InkWell(
         onTap: () =>widget.onGoHomeClick() ,
         child: DrawerItem(
              icon:Icons.home ,
              text: AppLocalizations.of(context)!.go_to_home,
            ),
       ),
        SizedBox(height: height*0.02,),
        Divider(
          color: AppColors.whiteColor,
          thickness: 2,
          indent: width*0.05,
          endIndent: width*0.05,
        ),
        SizedBox(height: height*0.02,),
        DrawerItem(
          icon:Icons.format_paint_outlined ,
          text: AppLocalizations.of(context)!.theme,
        ),
        CustomWidget(
            onTap: () {
              showModalBottomSheet(
                  context: context,
                  builder: (context) =>  ThemeBottomSheet()
              );
            },
            text:themeProvider.theme ==ThemeMode.dark ?
            AppLocalizations.of(context)!.dark :
            AppLocalizations.of(context)!.light,
          ),

        SizedBox(height: height*0.01,),
        Divider(
          color: AppColors.whiteColor,
          thickness: 2,
          indent: width*0.05,
          endIndent: width*0.05,
        ),
        SizedBox(height: height*0.02,),
        DrawerItem(
          icon:Icons.language ,
          text: AppLocalizations.of(context)!.language,
        ),
        CustomWidget(
          onTap: () {
            showModalBottomSheet(
                context: context,
                builder: (context) =>  LanguageBottomSheet()
            );
          },
          text:
          languageProvider.appLanguage=='en'?
          AppLocalizations.of(context)!.english :
          AppLocalizations.of(context)!.arabic
        ),
      ],
    );
  }




}

