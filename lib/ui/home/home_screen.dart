import 'package:flutter/material.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/home/all_categories/category/category.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:provider/provider.dart';
import '../../drawer/drawer.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/search_provider.dart';
import 'all_categories/all_categories.dart';
import 'category_details/category_details.dart';

class HomeScreen extends StatefulWidget {
    HomeScreen({super.key});
   bool isClicked=false;
   TextEditingController searchController =TextEditingController();

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
List<Category>categoriesList=Category.generateCategories(ThemeProvider().isDarkTheme());

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    SearchProvider searchProvider=Provider.of<SearchProvider>(context);
    var height =MediaQuery.of(context).size.height;


    return Scaffold(
      appBar: AppBar(
        toolbarHeight: height*0.1,
        actions: [
          InkWell(
              onTap:() {
            // widget.isClicked=true;
            //  setState(() {
            //  });
                setState(() {
                  widget.isClicked = !widget.isClicked;
                  if (!widget.isClicked) {
                    widget.searchController.clear();
                    searchProvider.setOnChangedText('');
                  }
                });
              },
              child: Icon(Icons.search,
              color: Theme.of(context).cardColor,
              size: 30,
              )),
        SizedBox(width: width*0.03,)
        ],
          title:widget.isClicked ?TextField(
            controller: widget.searchController,
            cursorColor: Theme.of(context).cardColor,
            decoration: InputDecoration(
                focusedBorder:generateOutlineBorder(),
                enabledBorder: generateOutlineBorder(),
                border: generateOutlineBorder()
            ),
            style: TextStyle(
              color: Theme.of(context).cardColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              decorationColor: AppColors.transparentColor,
              decoration: TextDecoration.none,
            ),
            onChanged: (newText) {
              //to do search by new text
              searchProvider.setOnChangedText(newText);
            },
          ):
          Text(
            selectedCategory ==null ?
            AppLocalizations.of(context)!.home
                : selectedCategory!.title
          ,style:Theme.of(context).textTheme.headlineLarge,
          )
        ,
      ),
      drawer: widget.isClicked? null : Drawer(
        backgroundColor: AppColors.blackColor,
        width: width*0.7,
        child: DrawerWidget(onGoHomeClick: () => onGoHomeClick(),),
      ),
      body: selectedCategory==null ?
      AllCategories(onCategoryItemClick: onCategoryItemClick) :
      CategoryDetails(category: selectedCategory!,)
     ,
    );
  }

  Category? selectedCategory;
  void onCategoryItemClick (Category newSelectedCategory){
    selectedCategory=newSelectedCategory;
    setState(() {

    });
  }
  void onGoHomeClick(){
    selectedCategory=null;
    Navigator.pop(context);
    setState(() {

    });
  }
  OutlineInputBorder generateOutlineBorder(){
    return OutlineInputBorder(
        borderRadius:BorderRadius.circular(16) ,
        borderSide: BorderSide(
          color: Theme.of(context).cardColor,
          width: 1.5,
        )
    );
  }

}

