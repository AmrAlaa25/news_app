import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/api_end_points.dart';
import 'package:news_app/models/news/New_response.dart';
import 'package:news_app/models/news/News.dart';
import 'package:news_app/models/source/Source_response.dart';

class ApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=e06b36bfe73f4d3eaacfaf0b7956cdfd
  // https://newsapi.org/v2/everything?q=bitcoin&apiKey=e06b36bfe73f4d3eaacfaf0b7956cdfd

  static Future<SourceResponse> getSource({required String categoryId,String locale='en'}) async {
    try {
      var uri = Uri.https(ApiConstants.baseUrl, ApiEndPoints.sourceApi, {
        'apiKey': ApiConstants.apiKey1,
        'category':categoryId,
        'language':locale,

      });
      var response = await http.get(uri);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

 static Future<NewResponse> getNews({required String sourceId,int page=1,int pageSize=10}) async {
    try {
      var uri = Uri.https(ApiConstants.baseUrl, ApiEndPoints.newsApi, {
        'apiKey': ApiConstants.apiKey1,
        'sources': sourceId,
        'page':page.toString(),
        'pageSize':pageSize.toString()
      });
      var response = await http.get(uri);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
static Future<NewResponse> searchNews({required String searchQuery,int page=1,int pageSize=10}) async {
   try{
     Uri url=Uri.https(ApiConstants.baseUrl,ApiEndPoints.newsApi ,{
       'apiKey': ApiConstants.apiKey1,
         'q': searchQuery ,
       'page':page.toString(),
       'pageSize':pageSize.toString()
     }   );
     var response= await http.get(url);
     var responseBody=response.body;
     var json=jsonDecode(responseBody);
     return NewResponse.fromJson(json);



   }catch(e){
     rethrow;
   }
}



}
