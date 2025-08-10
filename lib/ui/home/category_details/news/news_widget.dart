import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:news_app/ui/home/category_details/news/news_item.dart';
import 'package:news_app/utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
   NewsWidget({super.key,required this.source});
  Source source ;

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse?>(

        future:ApiManager.getNewsBySourceId(widget.source.id!),
        builder: (context, snapshot) {
          //if loading
          if (snapshot.connectionState ==ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.greyColor,
              ),
            );
          }
         //error client side net masln
          else if (snapshot.hasError){
            return Column(
              children: [
                Text('${snapshot.error}' ,
                style: Theme.of(context).textTheme.labelMedium,)
                ,ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greyColor
                    ),
                    onPressed: () {
                    ApiManager.getNewsBySourceId(widget.source.id??'');
                },
                    child: Text('Try again',
                      style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          //todo:server=>response=>sucess,error
          if(snapshot.data?.status != 'ok'){
            return   Column(
              children: [
                Text(snapshot.data!.message!,
                  style: Theme.of(context).textTheme.labelMedium,)
                ,ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.greyColor
                    ),
                    onPressed: () {
                      ApiManager.getNewsBySourceId(widget.source.id??'');
                    },
                    child: Text('Try again',
                      style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          //todo:server =>success
          var newsList=snapshot.data?.articles ?? [];
          return ListView.builder(
              scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return NewsItem(news: newsList[index]);
                  },
                  itemCount: newsList.length,
              );


        },);
  }
}
