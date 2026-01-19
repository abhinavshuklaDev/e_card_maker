import 'dart:convert';


final Url = 'http:/10.113.66.239:5000/';
final url = 'http://192.168.6.141:5000/';
final registration = url + 'api/users/signup';
final loginUrl = url + "api/users/login";
final forgotUrl = url + "api/users/forgotpassword";
final myProfileUrl = url + "api/users/myprofile";
final updateProfileUrl = url + "api/users/updateprofile";
final deleteUrl = url + "api/users/deleteprofile";
final cardCreateUrl = url + "api/cards/createcard";
final myCardUrl = url + "api/cards/mycards";


Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  Welcome({
    required this.status,
    required this.token,
    required this.data,
  });

  String status;
  String token;
  Data data;

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    status: json["status"],
    token: json["token"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "token": token,
    "data": data.toJson(),
  };
}

class Data {
  Data({
    required this.user,
  });

  ProfileModel user;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: ProfileModel.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "user": user.toJson(),
  };
}


class ProfileModel {

  Location location;
  String id;
  String name;
  String email;
  int contect;
  List<String> recivedCards;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  ProfileModel({
    required this.location,
    required this.id,
    required this.name,
    required this.email,
    required this.contect,
    required this.recivedCards,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json)=> ProfileModel(
    location: Location.fromJson(json["location"]),
    id: json["_id"],
    name: json["name"],
    email: json["email"],
    contect: json["contect"],
    recivedCards: List<String>.from(json["recivedCards"].map((x) => x)),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String,dynamic> toJson() =>
  {
    "location": location.toJson(),
    "_id": id,
    "name": name,
    "email": email,
    "contect": contect,
    "recivedCards": List<dynamic>.from(recivedCards.map((x) => x)),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}
class Location {
  Location({
    required this.type,
  });

  String type;

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
  };
}
