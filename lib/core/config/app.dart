import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_session.dart';

class App {
  App._();
  static App? _app;
  static App get instance => _app ?? (_app = App._());

  /// App Session
  static UserSession _session = UserSession.empty();
  static UserSession get currentSession => _session;
  static bool isOnboarded = false;

  static Future<UserSession> getCurrentSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var data = prefs.getString("session_data");
    if (data != null && data.isNotEmpty) {
      try {
        _session = UserSession.fromJson(jsonDecode(data));
      } catch (e) {
        _session = UserSession.empty();
      }
    }
    return Future.value(_session);
  }

  static Future<UserSession> setCurrentSession(UserSession session) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_data', jsonEncode(session.toJson()));
    _session = session;
    return getCurrentSession();
  }

  static Future<void> setOnboardUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isOnboard', true);
    isOnboarded = true;
  }

  static Future<bool> getOnboardUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var data = prefs.getBool("isOnboard");
    if (data != null && data) {
      isOnboarded = data;
    }
    return Future.value(isOnboarded);
  }

  static Future<void> logOut() async {
    await App.setCurrentSession(UserSession.empty());
  }
}
