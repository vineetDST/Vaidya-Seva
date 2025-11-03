import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserSecureStorage {
  static final _storage = FlutterSecureStorage(aOptions: AndroidOptions(
    encryptedSharedPreferences: false,
  ));

  static const _keyUsernameid = 'usernameid';
  static const _keyUsernameval = 'usernameval';
  static const _keyUserCardNumeval = 'usercardnumval';
  static const _keyUserUHIDval = 'useruhidval';
  static const _keyUserPhotoval = 'userphotoval';
  static const _keyTokenvalue = 'Token';
  static const _keyChecklogin = 'IfLoggedin';
  static const _keyCheckGuestlogin = 'IfGuestLoggedin';
  static const _keyLanguageSelected = 'LanguageSelected';
  static const _keyAppVersionval = 'appversionnum';

  static Future setUsername(String username) async =>
      await _storage.write(key: _keyUsernameid, value: username);

  static Future<String?> getUsername() async =>
      await _storage.read(key: _keyUsernameid);

  static Future setUsernameval(String usernameval) async =>
      await _storage.write(key: _keyUsernameval, value: usernameval);

  static Future<String?> getUsernameval() async =>
      await _storage.read(key: _keyUsernameval);

  static Future setUserCardNumval(String usercardnumval) async =>
      await _storage.write(key: _keyUserCardNumeval, value: usercardnumval);

  static Future<String?> getUserCardNumval() async =>
      await _storage.read(key: _keyUserCardNumeval);

  static Future setUserUHIDval(String useruhidval) async =>
      await _storage.write(key: _keyUserUHIDval, value: useruhidval);

  static Future<String?> getUserUHIDval() async =>
      await _storage.read(key: _keyUserUHIDval);

  static Future setUserPhotoval(String userphotoval) async =>
      await _storage.write(key: _keyUserPhotoval, value: userphotoval);

  static Future<String?> getUserPhotoval() async =>
      await _storage.read(key: _keyUserPhotoval);

  static Future setAppVersionval(String userversionval) async =>
      await _storage.write(key: _keyAppVersionval, value: userversionval);

  static Future<String?> getAppVersionval() async =>
      await _storage.read(key: _keyAppVersionval);

  static Future setTokenvalue(String Token) async =>
      await _storage.write(key: _keyTokenvalue, value: Token);

  static Future<String?> getTokenvalue() async =>
      await _storage.read(key: _keyTokenvalue);

  static Future setIfLogged(String IfLoggedin) async =>
      await _storage.write(key: _keyChecklogin, value: IfLoggedin);

  static Future<String?> getIfLogged() async =>
      await _storage.read(key: _keyChecklogin);

  static Future setIfGuestLogged(String IfGuestLoggedin) async =>
      await _storage.write(key: _keyCheckGuestlogin, value: IfGuestLoggedin);

  static Future<String?> getIfGuestLogged() async =>
      await _storage.read(key: _keyCheckGuestlogin);

  static Future setLanguageSelected(String LanguageSelectedVal) async =>
      await _storage.write(
          key: _keyLanguageSelected, value: LanguageSelectedVal);

  static Future<String?> getLanguageSelected() async =>
      await _storage.read(key: _keyLanguageSelected);
}
