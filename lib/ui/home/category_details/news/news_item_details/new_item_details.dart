import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../model/NewsResponse.dart';

class NewsItemDetails extends StatelessWidget {

  News? news;
   NewsItemDetails({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return Container(
      height: height*0.55,
      padding: EdgeInsets.symmetric(
        horizontal: width*0.02,
        vertical: height*0.02
      ),
      child:SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news!.urlToImage ?? '',
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator(
                      color: AppColors.greyColor,
                    )),
                errorWidget: (context, url, error) => Icon(Icons.error),
              )),
            SizedBox(height: height*0.02,),
            Text(
              maxLines: 4,
              getTrimmedContent(  news!.content?? " ",maxLength: 100),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              overflow: TextOverflow.ellipsis,
            ),),
            SizedBox(height: height*0.02,),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                  padding: EdgeInsets.symmetric(
                    vertical: height*0.02
                  )
                ),
                onPressed: () {
              //go to same page on web
                  openInBrowser(Uri.parse(news!.url ?? ''));

            },
            child:Text(AppLocalizations.of(context)!.view_full_article,
              style:Theme.of(context).textTheme.labelLarge ,))
          ],
        ),
      ),
    );
  }

  String getTrimmedContent(String? content ,{int maxLength=100}){
    if (content == null || content.isEmpty) return " ";
     if(content.length<=maxLength){
      return content;
    }
     else{
      int remainingChars=content.length-maxLength;
      return '${content.substring(0,maxLength)}  [ +$remainingChars chars ]';
    }
}
  Future<void> openInBrowser(url) async {
    final Uri url = Uri.parse(news!.url ?? "");
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
