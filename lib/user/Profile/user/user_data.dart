import 'dart:convert';

import 'user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserData {
  static late SharedPreferences _preferences;
  static const _keyUser = 'user';

  static User myUser = User(
    image:
    "https://d2v9ipibika81v.cloudfront.net/uploads/sites/210/Profile-Icon.png",
    name: 'Abhinav Shukla',
    email: 'abhinav.shkla@volansys.com',
    phone: '6351349815',
    aboutMeDescription: 'Business',
  );

  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();

  static Future setUser(User user) async {
    final json = jsonEncode(user.toJson());

    await _preferences.setString(_keyUser, json);
  }

  static User getUser() {
    final json = _preferences.getString(_keyUser);

    return json == null ? myUser : User.fromJson(jsonDecode(json));
  }
}