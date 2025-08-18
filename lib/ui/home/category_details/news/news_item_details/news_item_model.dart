import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';

import '../../../../../model/NewsResponse.dart';

class NewsItemModel extends ChangeNotifier{
  //hold data-handle logic
  List<News>?newsList;
  String? errorMessage;

  void getNewsBySourceId(String sourceId,)async{
    try{
      var response=await ApiManager.getNewsBySourceId(sourceId);
      if(response?.status =='error'){
        errorMessage=response!.message!;
      }else{
        //todo:sucess
        newsList=response!.articles;
      }
    }catch(e){
      errorMessage=e.toString();
    }
notifyListeners();
  }
  // Future<List<News>>getListNews(String sourceId,int page,{int pageSize=20})async{
  //   var response=await ApiManager.getNewsBySourceId(sourceId,page: page,pageSize: pageSize);
  //   if(response?.status =='error'){
  //     errorMessage=response!.message!;
  //     return newsList=[];
  //   }else{
  //     //todo:sucess
  //     return newsList= response?.articles ?? [];
  //   }
  //
  // }


}