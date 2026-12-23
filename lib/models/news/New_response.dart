import 'News.dart';

class NewResponse {
  NewResponse({
      this.status, 
      this.totalResults, 
      this.articles,
       this.code,
    this.message
  });

  NewResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message= json['message'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = [];
      json['articles'].forEach((v) {
        articles?.add(News.fromJson(v));
      });
    }
  }
  String? status;
  String? code;
  String? message;
  num? totalResults;
  List<News>? articles;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['totalResults'] = totalResults;
    if (articles != null) {
      map['articles'] = articles?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}