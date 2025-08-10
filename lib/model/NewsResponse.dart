
import 'SourceResponse.dart';

class NewsResponse {
  NewsResponse({
      this.status, 
      this.totalResults, 
      this.articles,
      this.message,
      this.code
  });

  NewsResponse.fromJson(dynamic json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = [];
      json['articles'].forEach((v) {
        articles?.add(News.fromJson(v));
      });
    }
  }
  String? status;
  int? totalResults;
  List<News>? articles;
  String? code;
  String? message ;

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

/// source : {"id":null,"name":"Gizmodo.com"}
/// author : "Luc Olinga"
/// title : "Bitcoin Is Lost In Washington, and Nobody Is Looking for It"
/// description : "Congress just passed its biggest crypto law ever, and Bitcoin didn’t even get a mention. Once the face of financial rebellion, it’s now sidelined while stablecoins take the spotlight."
/// url : "https://gizmodo.com/bitcoin-is-lost-in-washington-and-nobody-is-looking-for-it-2000631719"
/// urlToImage : "https://gizmodo.com/app/uploads/2023/04/16e5700ae24064ff50deef40ec83875d.jpg"
/// publishedAt : "2025-07-19T12:48:58Z"
/// content : "Bitcoin may be the most famous cryptocurrency on the planet, but in Washington, its suddenly the ghost at the party.\r\nThis week, lawmakers passed the GENIUS Act, the first-ever U.S. law focused entir… [+2242 chars]"

class News {
  News({
      this.source, 
      this.author, 
      this.title, 
      this.description, 
      this.url, 
      this.urlToImage, 
      this.publishedAt, 
      this.content,});

  News.fromJson(dynamic json) {
    source = json['source'] != null ? Source.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (source != null) {
      map['source'] = source?.toJson();
    }
    map['author'] = author;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['urlToImage'] = urlToImage;
    map['publishedAt'] = publishedAt;
    map['content'] = content;
    return map;
  }

}
