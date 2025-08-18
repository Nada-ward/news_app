import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/home/all_categories/category/category.dart';
import 'package:provider/provider.dart';
import 'category/category_item.dart';

typedef OnCategoryItemClick = void Function (Category);
// ignore: must_be_immutable
class AllCategories extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick;
  List<Category>categoriesList = [];

  AllCategories({super.key, required this.onCategoryItemClick});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    categoriesList = Category.generateCategories(
        themeProvider.isDarkTheme() ? true : false
    );

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.03,
          vertical: height * 0.02
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // business sports general health // entertainment //  science  technology
          Text(
            "${AppLocalizations.of(context)!.good_morning}\n ${AppLocalizations
                .of(context)!.here_is_some_news_for_you}",
            style: Theme
                .of(context)
                .textTheme
                .headlineMedium,),
          SizedBox(height: height * 0.02,),
          Expanded(
            child: ListView.separated(itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  //change home to categoryDetails
                  onCategoryItemClick(categoriesList[index]);
                },
                child: CategoryItem(index: index,
                    isEven: index % 2 == 0 ? true : false,
                    category: categoriesList[index]),
              );
            },
                separatorBuilder: (context, index) {
                  return SizedBox(height: height * 0.02,);
                },
                itemCount: categoriesList.length),
          )

        ],
      ),
    );
  }
}
