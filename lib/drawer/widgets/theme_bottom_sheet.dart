import 'package:flutter/material.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/app_colors.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context) ;
    return Container(
      height: height*0.4,
      width: width,
      padding: EdgeInsets.symmetric(
        horizontal: height*0.04,
        vertical: width*0.06,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
              onTap: () {
            themeProvider.changeThemeMode(ThemeMode.dark);
              },
              child:themeProvider.isDarkTheme()?
                  getSelectedTheme(text:  AppLocalizations.of(context)!.dark):
                  getUnSelectedTheme(text: AppLocalizations.of(context)!.dark)
          ),
        SizedBox(height: height*0.02,)
        , InkWell(
              onTap: () {
                themeProvider.changeThemeMode(ThemeMode.light);
              },
              child: !themeProvider.isDarkTheme()?
              getSelectedTheme(text:  AppLocalizations.of(context)!.light):
              getUnSelectedTheme(text: AppLocalizations.of(context)!.light))
        ],
      ),
    );
  }

  Widget getSelectedTheme({required String text}){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text,style: AppStyles.medium20Black),
        Icon(Icons.check,color: AppColors.blackColor,size: 30,)
      ],
    );
  }
  Widget getUnSelectedTheme({required String text}){
    return  Text(text,style: AppStyles.medium20Black);
  }

}
