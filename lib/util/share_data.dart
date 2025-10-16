import 'package:shared_preferences/shared_preferences.dart';

class ShareData {
  static late SharedPreferences sharedPreferences;
  ShareData() {
    initShare();
  }

  void initShare() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static set accessToken(token) {
    sharedPreferences.setString('token', token);
  }

  static get accessToken => sharedPreferences.getString('token');
  static set username(username) {
    sharedPreferences.setString('username', username);
  }

  static get username => sharedPreferences.getString('username');
}
