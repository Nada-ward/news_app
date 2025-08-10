import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../../model/NewsResponse.dart';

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
              Flexible(child: Text('By : ${news.author ?? ""}', overflow: TextOverflow.ellipsis , maxLines: 1 , softWrap: true , style: Theme.of(context).textTheme.labelSmall,)),
              Text(timeago.format(DateTime.parse(news.publishedAt ?? ''), locale: 'en')
                  ,style: Theme.of(context).textTheme.labelSmall)
            ],
          )

        ],
      ),

    );
  }
}
