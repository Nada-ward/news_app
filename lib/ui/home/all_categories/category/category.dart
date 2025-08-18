import 'package:news_app/utils/assets_manager.dart';
class Category{

  String id ;
  String image;
  String title;
  Category({required this.image,required this.title,required this.id});

   static List<Category> generateCategories(bool isDark){
    //business entertainment general health science sports technology

   return [
    Category(image: isDark?
    AssetsManager.generalDark :AssetsManager.generalLight ,
        title:'General' , id: 'general'),
    Category(image: isDark?
    AssetsManager.businessDark :AssetsManager.businessLight,
        title: 'Business' , id: 'business'),
    Category(image:  isDark?
    AssetsManager.sportsDark :AssetsManager.sportsLight,
        title: 'Sports' , id: 'sports'),
    Category(image:  isDark?
    AssetsManager.entertainmentDark :AssetsManager.entertainmentLight,
        title: "Entertainment" , id: 'entertainment'),
    Category(image:  isDark?
    AssetsManager.healthDark: AssetsManager.healthLight,
        title: "Health", id: 'health'),
    Category(image:  isDark?
    AssetsManager.scienceDark: AssetsManager.scienceLight
        , title: "Science" , id: 'science'),
    Category(image: isDark?
    AssetsManager.technologyDark: AssetsManager.technologyLight,
        title: "Technology" , id: 'technology'),
   ];
  }

}