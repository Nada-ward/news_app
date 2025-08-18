import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:news_app/providers/search_provider.dart';
import 'package:news_app/ui/home/category_details/news/news_item.dart';
import 'package:news_app/ui/home/category_details/news/news_item_details/news_item_model.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:provider/provider.dart';

import 'news_item_details/new_item_details.dart';

// ignore: must_be_immutable
class NewsWidget extends StatefulWidget {
   NewsWidget({super.key,required this.source});
  Source source ;

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  NewsItemModel viewModel=NewsItemModel();

  // late final _pagingController = PagingController<int, News>(
  //   getNextPageKey: (state) => state.lastPageIsEmpty ? null : state.nextIntPageKey,
  //   fetchPage: (pageKey) => viewModel.getListNews(widget.source.id??'', pageKey),
  // );
@override
  void initState() {
    // TODO: implement initState
 viewModel.getNewsBySourceId(widget.source.id??'');
    super.initState();
  }
  // @override
  // void dispose() {
  //   _pagingController.dispose();
  //   super.dispose();
  // }
  @override
  Widget build(BuildContext context) {
    // SearchProvider searchProvider = Provider.of<SearchProvider>(context);
    // String onChangedText = searchProvider.onChangedText ?? '';

    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child:
      Consumer<NewsItemModel>(builder: (context, viewModel, child) {
        if (viewModel.errorMessage != null) {
          //todo:error
          return Column(
            children: [
              Text(viewModel.errorMessage!,
                style: Theme
                    .of(context)
                    .textTheme
                    .labelMedium,)
              , ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greyColor
                  ),
                  onPressed: () {
                    ApiManager.getNewsBySourceId(widget.source.id ?? '');
                  },
                  child: Text('Try again',
                    style: Theme
                        .of(context)
                        .textTheme
                        .labelMedium,))
            ],
          );
        }
        else if (viewModel.newsList == null) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }
        else {
        return  ListView.builder(
            itemBuilder: (context, index) {
              return InkWell(
                  onTap: () {
                    showNewDeatils(context, viewModel.newsList![index]);
                  },
                  child: NewsItem(news: viewModel.newsList![index]));
            },
            itemCount: viewModel.newsList!.length,
          );
        }
        // FutureBuilder<NewsResponse?>(
        //
        //   future: ApiManager.getNewsBySourceId(widget.source.id!),
        //   builder: (context, snapshot) {
        //     //if loading
        //     if (snapshot.connectionState == ConnectionState.waiting) {
        //       return Center(
        //         child: CircularProgressIndicator(
        //           color: AppColors.greyColor,
        //         ),
        //       );
        //     }
        //     //error client side net masln
        //     else if (snapshot.hasError) {
        //       return Column(
        //         children: [
        //           Text('${snapshot.error}',
        //             style: Theme
        //                 .of(context)
        //                 .textTheme
        //                 .labelMedium,)
        //           , ElevatedButton(
        //               style: ElevatedButton.styleFrom(
        //                   backgroundColor: AppColors.greyColor
        //               ),
        //               onPressed: () {
        //                 ApiManager.getNewsBySourceId(widget.source.id ?? '');
        //               },
        //               child: Text('Try again',
        //                 style: Theme
        //                     .of(context)
        //                     .textTheme
        //                     .labelMedium,))
        //         ],
        //       );
        //     }
        //     //todo:server=>response=>sucess,error
        //     if (snapshot.data?.status != 'ok') {
        //       return Column(
        //         children: [
        //           Text(snapshot.data!.message!,
        //             style: Theme
        //                 .of(context)
        //                 .textTheme
        //                 .labelMedium,)
        //           , ElevatedButton(
        //               style: ElevatedButton.styleFrom(
        //                   backgroundColor: AppColors.greyColor
        //               ),
        //               onPressed: () {
        //                 ApiManager.getNewsBySourceId(widget.source.id ?? '');
        //               },
        //               child: Text('Try again',
        //                 style: Theme
        //                     .of(context)
        //                     .textTheme
        //                     .labelMedium,))
        //         ],
        //       );
        //     }
        //     //todo:server =>success
        //     var newsList = snapshot.data?.articles ?? [];
        //     if (onChangedText.isNotEmpty) {
        //       newsList = newsList.where((news) {
        //         return news.title?.toLowerCase().contains(
        //             onChangedText.toLowerCase()) ?? false;
        //       }).toList();
        //     }
        //
        //     return ListView.builder(
        //       scrollDirection: Axis.vertical,
        //       itemBuilder: (context, index) {
        //         return InkWell(
        //             onTap: () {
        //               showNewDeatils(context, newsList[index]);
        //             },
        //             child: NewsItem(news: newsList[index]));
        //       },
        //       itemCount: newsList.length,
        //     );
        //   },),
      }));
  }

  void showNewDeatils(BuildContext context, News news) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Theme
          .of(context)
          .cardColor,
      context: context,
      builder: (context) => NewsItemDetails(news: news),);
  }
}
