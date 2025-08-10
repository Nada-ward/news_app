import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:news_app/ui/home/source/source_tab_widget.dart';
import 'package:news_app/utils/app_colors.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceResponse?>(
        future: ApiManager.getSources(),
        builder: (context, snapshot) {
          //todo : we have 4 cases to handle
          //1-if loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.greyColor,
              ),
            );
          }
          //2- if error from our side like internet issue
           if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('SomeThing went wrong.'
                    , style: Theme
                        .of(context)
                        .textTheme
                        .labelMedium,),
                  ElevatedButton(onPressed: () {
                    ApiManager.getSources();
                    setState(() {

                    });

                  }, child: Text('try again.', style: Theme
                      .of(context)
                      .textTheme
                      .labelMedium,))
                ],
              ),
            );
          }
          //3-if error from server
           if (snapshot.hasData && snapshot.data?.status != 'ok'){
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('SomeThing went Wrong !',
                  style: Theme
                      .of(context)
                      .textTheme
                      .labelMedium,
                ),
                ElevatedButton(onPressed: () {
                  setState(() {

                  });
                },
                    child: Text('try again', style: Theme
                        .of(context)
                        .textTheme
                        .labelMedium,))
              ],
            );
          }
          //4-if response status :ok
          var sourceList = snapshot.data?.sources ?? [];
          return  SourceTabWidget(sourcesList: sourceList);
        });
  }
}
