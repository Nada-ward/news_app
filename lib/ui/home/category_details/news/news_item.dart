
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import '../../../../model/NewsResponse.dart';

// ignore: must_be_immutable
class NewsItem extends StatelessWidget {
   NewsItem({super.key,required this.news});
   News news;
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return Container(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.symmetric(
          horizontal: width*0.02,
          vertical: height*0.01
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width*0.02,
        vertical: height*0.01
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
           color: Theme.of(context).cardColor,
          width: 1
        )
      ),
      child: Column(
        children: [
        ClipRRect(
         borderRadius:BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: news.urlToImage ?? '',
            placeholder: (context, url) =>
                Center(child: CircularProgressIndicator(
                  color: AppColors.greyColor,
                )),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),

          // Image.network(news.urlToImage ?? ''),
        ),
          SizedBox(height: height*0.01,),
          Text(news.title ?? '',
            style:Theme.of(context).textTheme.labelLarge ,),
          SizedBox(height: height*0.02,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                'By : ${news.author != null
                    ? (news.author!.length >= 10
                    ? news.author!.substring(0, 10)
                    : news.author!)
                    : ""}',
              ),
              Text(getMinutesAgo(DateTime.parse(news.publishedAt ?? ''))
                  ,style: Theme.of(context).textTheme.labelSmall)
            ],
          )
        ],
      ),

    );
  }
  String getMinutesAgo(DateTime dateTime){
    final now=DateTime.now();
    final difference=now.difference(dateTime);
    final minutes=difference.inMinutes;
    return '$minutes Minutes Ago';
  }

  // void showNewDeatils(BuildContext context,News news) {
  //   showModalBottomSheet(
  //     backgroundColor: Theme.of(context).cardColor,
  //     context: context,
  //       builder: (context) => NewsItemDetails(news: news),);
  // }
}
