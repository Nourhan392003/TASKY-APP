

import 'package:shared_preferences/shared_preferences.dart';

abstract class AppSharedPrefrance {
  // final sharedPreference prefs= await sharedPreference.getInstance();
  static  SharedPreferences? pref;
  static Future<void> initSharedPrefrence() async =>
      pref = await SharedPreferences.getInstance();


  static Future<void> savedData(String key, dynamic value) async {
    if (value is String) {
      await pref!.setString(key, value);
    } else if (value is bool) {
      await pref!.setBool(key, value);
    } else if (value is int) {
      await pref!.setInt(key, value);
    } else if (value is double) {
      await pref!.setDouble(key, value);
    } else {
      print('not saved');
    }
  }

  static Future<Object?> getData(String key) async {
    return pref!.get(key);
  }

  static Future<void> removeData(String key) async {
    await pref!.remove(key);
  }
}
