import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';

import '../../../model/SourceResponse.dart';

class SourcesViewModel extends ChangeNotifier{
  List<Source>?sourcesList;
  String? errorMessage;

  Future<void> getSources(String categoryId) async {
    //reinitaize
    // sourcesList=null;
    // errorMessage=null;
    // notifyListeners();
    try{
    var response=await ApiManager.getSources(categoryId);
    if(response?.status=='error'){
      errorMessage=response!.message!;
    }else{
      sourcesList=response!.sources!;
    }
    }catch(e){
      errorMessage=e.toString();
    }
notifyListeners();
  }


}