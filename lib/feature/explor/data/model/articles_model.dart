class ArticlesResponseModel {
  String? status;
  int? totalResults;
  List<ArticlesModel>? articles;

  ArticlesResponseModel({this.status, this.totalResults, this.articles});

  ArticlesResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = <ArticlesModel>[];
      json['articles'].forEach((v) {
        articles!.add(ArticlesModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    // ignore: prefer_collection_literals
    final Map<String, dynamic> data = Map<String, dynamic>();
    // ignore: unnecessary_this
    data['status'] = this.status;
    // ignore: unnecessary_this
    data['totalResults'] = this.totalResults;
    // ignore: unnecessary_this
    if (this.articles != null) {
      // ignore: unnecessary_this
      data['articles'] = this.articles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ArticlesModel {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  ArticlesModel({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  ArticlesModel.fromJson(Map<String, dynamic> json) {
    source = json['source'] != null
        ? Source.fromJson(json['source'])
        : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    // ignore: prefer_collection_literals
    final Map<String, dynamic> data = Map<String, dynamic>();
    // ignore: unnecessary_this
    if (this.source != null) {
      // ignore: unnecessary_this
      data['source'] = this.source!.toJson();
    }
    // ignore: unnecessary_this
    data['author'] = this.author;
    // ignore: unnecessary_this
    data['title'] = this.title;
    // ignore: unnecessary_this
    data['description'] = this.description;
    // ignore: unnecessary_this
    data['url'] = this.url;
    // ignore: unnecessary_this
    data['urlToImage'] = this.urlToImage;
    // ignore: unnecessary_this
    data['publishedAt'] = this.publishedAt;
    // ignore: unnecessary_this
    data['content'] = this.content;
    return data;
  }
}

class Source {
  String? id;
  String? name;

  Source({this.id, this.name});

  Source.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    // ignore: prefer_collection_literals
    final Map<String, dynamic> data = Map<String, dynamic>();
    // ignore: unnecessary_this
    data['id'] = this.id;
    // ignore: unnecessary_this
    data['name'] = this.name;
    return data;
  }
}