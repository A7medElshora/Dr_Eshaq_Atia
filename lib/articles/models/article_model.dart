import 'dart:convert';

ArticleModel articleModelFromJson(String str) =>
    ArticleModel.fromJson(json.decode(str));

String articleModelToJson(ArticleModel data) => json.encode(data.toJson());

class ArticleModel {
  ArticleModel({
    num? id,
    String? name,
    String? title,
    String? img,
  }) {
    _id = id;
    _name = name;
    _title = title;
    _img = img;
  }

  ArticleModel.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _title = json['title'];
    _img = json['image_url'];
  }

  num? _id;
  String? _name;
  String? _title;
  String? _img;

  ArticleModel copyWith({
    num? id,
    String? name,
    String? title,
    String? img,
  }) =>
      ArticleModel(
        id: id ?? _id,
        name: name ?? _name,
        title: title ?? _title,
        img: img ?? _img,
      );

  num? get id => _id;

  String? get name => _name;

  String? get title => _title;

  String? get img => _img;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['title'] = _title;
    map['image_url'] = _img;
    return map;
  }
}
