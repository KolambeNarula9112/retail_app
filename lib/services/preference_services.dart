import 'package:retailopedia/model/preference_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceServices {
  static const _fcmToken = 'token';
  static const _id = 'id';
  static const _name = 'name';
  static const _email = 'email';
  static const _isIntroSeen = 'isIntroSeen';

  static Future<bool> isUserLoggedIn() async {
    print("Checking if user is logged in...");
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    final token = sharedPreferences.getString(_fcmToken);
    print("Token: $token");
    return (token != null);
  }

  static Future<void> setIntroSeen() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    await sharedPreferences.setBool(_isIntroSeen, true);
    print("Intro seen status set to true.");
  }

  static Future<bool> isIntroSeen() async {
    print("Checking if intro has been seen...");
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    final isIntroSeen = sharedPreferences.getBool(_isIntroSeen);
    print("Intro seen: $isIntroSeen");
    return (isIntroSeen ?? false);
  }

  static Future<void> storeUserData(
      {required PreferenceModel preference}) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    await sharedPreferences.setInt(_id, preference.id);
    await sharedPreferences.setString(_name, preference.name);
    await sharedPreferences.setString(_email, preference.email);
    await sharedPreferences.setString(_fcmToken, preference.token);
    print("User data stored: ${preference.toString()}");
  }

  static Future<void> cleanUserData() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    await sharedPreferences.remove(_id);
    await sharedPreferences.remove(_name);
    await sharedPreferences.remove(_email);
    await sharedPreferences.remove(_fcmToken);
    print("User data cleared.");
  }

  static Future<PreferenceModel> getUserData() async {
    print("Fetching user data from preferences...");
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    final id = sharedPreferences.getInt(_id);
    final name = sharedPreferences.getString(_name);
    final email = sharedPreferences.getString(_email);
    final token = sharedPreferences.getString(_fcmToken);

    print("User data fetched: id=$id, name=$name, email=$email, token=$token");

    return PreferenceModel(
      id: id!,
      name: name!,
      email: email!,
      token: token!,
    );
  }

  static Future<String?> getToken() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    final token = sharedPreferences.getString(_fcmToken);
    print("Retrieved token: $token");
    return token;
  }
}
