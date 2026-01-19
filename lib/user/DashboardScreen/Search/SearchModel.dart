// To parse this JSON data, do
//
//     final searchModel = searchModelFromJson(jsonString);

import 'dart:convert';

List<SearchModel> searchModelFromJson(String str) => List<SearchModel>.from(json.decode(str).map((x) => SearchModel.fromJson(x)));

String searchModelToJson(List<SearchModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchModel {
  SearchModel({
    required this.id,
    required this.uid,
    required this.tid,
    required this.title,
    required this.category,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.linkdinLink,
    required this.facebookLink,
    required this.instagramLink,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  String id;
  String uid;
  String tid;
  String? title;
  String? category;
  String? email;
  int? phoneNumber;
  String? address;
  String? linkdinLink;
  String? facebookLink;
  String? instagramLink;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  factory SearchModel.fromJson(Map<String, dynamic> json) => SearchModel(
    id: json["_id"],
    uid: json["uid"],
    tid: json["tid"],
    title: json["title"],
    category: json["category"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    address: json["address"],
    linkdinLink: json["linkdinLink"],
    facebookLink: json["facebookLink"],
    instagramLink: json["instagramLink"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "uid": uid,
    "tid": tid,
    "title": title,
    "category": category,
    "email": email,
    "phoneNumber": phoneNumber,
    "address": address,
    "linkdinLink": linkdinLink,
    "facebookLink": facebookLink,
    "instagramLink": instagramLink,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}
