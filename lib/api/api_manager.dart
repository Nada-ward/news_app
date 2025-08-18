import 'dart:convert';
import 'package:news_app/model/NewsResponse.dart';
import '../model/SourceResponse.dart';
import 'api_constants.dart';
import 'package:http/http.dart' as http;
import 'end_points.dart';

class ApiManager{
  // take it from post man we will need it
  // https://newsapi.org/v2/top-headlines/sources?apiKey=cf6b5c3893324099ac0e04be25c3a765
  static Future<SourceResponse?> getSources(String categoryId)async{

    Uri url=Uri.https(
        //authority=> server name =>newsapi.org
      ApiConstants.baseUrl,EndPoints.sourceApi,
        {
          'apiKey':ApiConstants.apiKey,
           'category' :categoryId,

        });
    try{
      var response=await http.get(url);
      var responseBody= response.body;//todo:string
      //todo :String to json
      var json =jsonDecode(responseBody); //todo: json
      //todo:json =>object
      return SourceResponse.fromJson(json);
    // you can replace it all with
      // SourceResponse.fromJson(jsonDecode(response.body));
    }catch(e){
      rethrow ;
    }

  }
  static Future<NewsResponse?> getNewsBySourceId(String sourceId) async {
  //  https://newsapi.org/v2/everything?q=bitcoin&apiKey=cf6b5c3893324099ac0e04be25c3a765
    Uri url=Uri.https(ApiConstants.baseUrl,
    EndPoints.newsApi,
{
  "apiKey" :ApiConstants.apiKey,
  "sources":sourceId,
  // "pageSize":pageSize.toString(),
  // "page":page.toString()

});
    try{
      var response=await  http.get(url);
      var responseBody=response.body;
      var json=jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    }catch(e){
      rethrow ;
    }

  }
}