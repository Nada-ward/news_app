import 'package:flutter/material.dart';
import 'package:news_app/ui/home/all_categories/category/category.dart';
import 'package:news_app/ui/home/source/sources_view_model.dart';
import 'package:news_app/ui/home/source/source_tab_widget.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CategoryDetails extends StatefulWidget {
  Category category;
   CategoryDetails({super.key,required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}



class _CategoryDetailsState extends State<CategoryDetails> {
  SourcesViewModel viewModel=SourcesViewModel();
  @override
  void initState() {
   viewModel.getSources(widget.category.id);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child:
      Consumer<SourcesViewModel>(builder: (context, viewModel, child) {
        if(viewModel.errorMessage !=null){
          return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(viewModel.errorMessage!,
                          style: Theme
                              .of(context)
                              .textTheme
                              .labelMedium,
                        ),
                        ElevatedButton(onPressed: () {
                          viewModel.getSources(widget.category.id);
                        },
                            child: Text('try again', style: Theme
                                .of(context)
                                .textTheme
                                .labelMedium,))
                      ],
                    );
        }
        else if(viewModel.sourcesList ==null){
          return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.greyColor,
                      ),
                    );
        }else{
         return SourceTabWidget(sourcesList: viewModel.sourcesList!);
        }
      }),
      // FutureBuilder<SourceResponse?>(
      //     future: ApiManager.getSources(widget.category.id,languageProvider.appLanguage),
      //     builder: (context, snapshot) {
      //       //todo : we have 4 cases to handle
      //       //1-if loading
      //       if (snapshot.connectionState == ConnectionState.waiting) {
      //         return Center(
      //           child: CircularProgressIndicator(
      //             color: AppColors.greyColor,
      //           ),
      //         );
      //       }
      //       //2- if error from our side like internet issue
      //        if (snapshot.hasError) {
      //         return Center(
      //           child: Column(
      //             mainAxisAlignment: MainAxisAlignment.center,
      //             crossAxisAlignment: CrossAxisAlignment.center,
      //             children: [
      //               Text('SomeThing went wrong.'
      //                 , style: Theme
      //                     .of(context)
      //                     .textTheme
      //                     .labelMedium,),
      //               ElevatedButton(onPressed: () {
      //                 ApiManager.getSources(widget.category.id,languageProvider.appLanguage);
      //                 setState(() {
      //
      //                 });
      //
      //               }, child: Text('try again.', style: Theme
      //                   .of(context)
      //                   .textTheme
      //                   .labelMedium,))
      //             ],
      //           ),
      //         );
      //       }
      //       //3-if error from server
      //        if (snapshot.hasData && snapshot.data?.status != 'ok'){
      //         return Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           crossAxisAlignment: CrossAxisAlignment.stretch,
      //           children: [
      //             Text('SomeThing went Wrong !',
      //               style: Theme
      //                   .of(context)
      //                   .textTheme
      //                   .labelMedium,
      //             ),
      //             ElevatedButton(onPressed: () {
      //               setState(() {
      //
      //               });
      //             },
      //                 child: Text('try again', style: Theme
      //                     .of(context)
      //                     .textTheme
      //                     .labelMedium,))
      //           ],
      //         );
      //       }
      //       //4-if response status :ok
      //       var sourceList = snapshot.data?.sources ?? [];
      //       return SourceTabWidget(sourcesList: sourceList);
      //     }),
    );
  }
}
