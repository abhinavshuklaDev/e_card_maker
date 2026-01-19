import 'dart:convert';

CardModel welcomeFromJson(String str) => CardModel.fromJson(json.decode(str));

String welcomeToJson(CardModel data) => json.encode(data.toJson());

class CardModel {
  CardModel({

    required this.tid,
    required this.title,
    required this.category,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.linkdinLink,
    required this.facebookLink,
    required this.instagramLink,

  });


  String tid;
  String title;
  String category;
  String email;
  int phoneNumber;
  String address;
  String linkdinLink;
  String facebookLink;
  String instagramLink;


  factory CardModel.fromJson(Map<String, dynamic> json) => CardModel(
    tid: json["tid"],
    title: json["title"],
    category: json["category"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    address: json["address"],
    linkdinLink: json["linkdinLink"],
    facebookLink: json["facebookLink"],
    instagramLink: json["instagramLink"],

  );

  Map<String, dynamic> toJson() => {

    "tid": tid,
    "title": title,
    "category": category,
    "email": email,
    "phoneNumber": phoneNumber,
    "address": address,
    "linkdinLink": linkdinLink,
    "facebookLink": facebookLink,
    "instagramLink": instagramLink,

  };
}

class AtedAt {
  AtedAt({
    required this.date,
  });

  Date date;

  factory AtedAt.fromJson(Map<String, dynamic> json) => AtedAt(
    date: Date.fromJson(json["\u0024date"]),
  );

  Map<String, dynamic> toJson() => {
    "\u0024date": date.toJson(),
  };
}

class Date {
  Date({
    required this.numberLong,
  });

  String numberLong;

  factory Date.fromJson(Map<String, dynamic> json) => Date(
    numberLong: json["\u0024numberLong"],
  );

  Map<String, dynamic> toJson() => {
    "\u0024numberLong": numberLong,
  };
}

class Id {
  Id({
    required this.oid,
  });

  String oid;

  factory Id.fromJson(Map<String, dynamic> json) => Id(
    oid: json["\u0024oid"],
  );

  Map<String, dynamic> toJson() => {
    "\u0024oid": oid,
  };
}

class Logo {
  Logo({
    required this.binary,
  });

  Binary binary;

  factory Logo.fromJson(Map<String, dynamic> json) => Logo(
    binary: Binary.fromJson(json["\u0024binary"]),
  );

  Map<String, dynamic> toJson() => {
    "\u0024binary": binary.toJson(),
  };
}

class Binary {
  Binary({
    required this.base64,
    required this.subType,
  });

  String base64;
  String subType;

  factory Binary.fromJson(Map<String, dynamic> json) => Binary(
    base64: json["base64"],
    subType: json["subType"],
  );

  Map<String, dynamic> toJson() => {
    "base64": base64,
    "subType": subType,
  };
}
