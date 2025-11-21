import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routing/app_pages.dart';

class AppCache {
  static final AppCache _appCache = AppCache._internal();

  // existing keys
  static const isLogin = "isLogin";
  static const name = "name";
  static const email = "email";
  static const mobile = "mobile";
  static const agentuserID = "agentuserID";
  static const String _userIdKey = "user_id";
  static const state = "state";
  static const userType = "userType";
  var isInit = false;
  static const userFormNo = 'userFormNo';
  static const userPass = 'userPass';
  static const kFCMToken = 'FCMToken';
  static const String userIdNoKey = 'idNo';

  // NEW keys for login response
  static const kLId = "kLId";
  static const kHospitalCode = "kHospitalCode";
  static const kHospitalId = "kHospitalId";
  static const kHUserId = "kHUserId";

  SharedPreferences? _prefs;

  factory AppCache() {
    return _appCache;
  }

  Future<bool> checkInit() async {
    if (isInit && _prefs != null) {
      return true;
    } else {
      _prefs = await SharedPreferences.getInstance();
      isInit = true;
      return true;
    }
  }

  AppCache._internal() {
    SharedPreferences.getInstance().then((prefs) {
      _prefs = prefs;
      isInit = true;
    });
  }

  // ---------- existing helpers ----------
  isUserLoggedIn() {
    return _prefs?.getBool(isLogin) ?? false;
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    print("User session cleared");
  }

  clearCache() async {
    await checkInit();
    await _prefs?.setBool(isLogin, false);
    await _prefs?.clear();
  }

  setLoggedIn() async {
    await checkInit();
    await _prefs!.setBool(isLogin, true);
  }

  setUserType(user) async {
    await checkInit();
    await _prefs!.setString(userType, user);
  }

  Future<String?> getUserType() async {
    await checkInit();
    return await _prefs!.getString(userType);
  }

  setUserName(user) async {
    await checkInit();
    await _prefs!.setString(name, user);
  }

  Future<String?> getUserName() async {
    await checkInit();
    return await _prefs!.getString(name);
  }

  Future<String?> getUserMemberName() async {
    await checkInit();
    return _prefs!.getString('memberName');
  }

  Future<String?> getUserEmail() async {
    await checkInit();
    return _prefs!.getString(email);
  }

  setUserstate(user) async {
    await checkInit();
    await _prefs!.setString(state, user);
  }

  Future<String?> getUserstate() async {
    await checkInit();
    return _prefs!.getString(state);
  }

  Future<void> setUserId(String userId) async {
    await checkInit();
    await _prefs!.setString(_userIdKey, userId);
  }

  Future<String?> getUserId() async {
    await checkInit();
    return _prefs!.getString(userIdNoKey);
  }

  setUserMobile(user) async {
    await checkInit();
    await _prefs!.setString(mobile, user);
  }

  setUserAgentuserID(user) async {
    await checkInit();
    await _prefs!.setString(agentuserID, user);
  }

  Future<String?> getUserMobile() async {
    await checkInit();
    return _prefs!.getString(mobile);
  }

  Future<String?> getUserAgentuserID() async {
    await checkInit();
    return _prefs!.getString(agentuserID);
  }

  Future<void> setUserMemberName(String memberName) async {
    await checkInit();
    await _prefs!.setString('memberName', memberName);
  }

  Future<void> setUserEmail(String email) async {
    await checkInit();
    await _prefs!.setString('email', email);
  }

  setPaymentSessionId(String sessionId) async {
    await checkInit();
    await _prefs!.setString('paymentSessionId', sessionId);
  }

  Future<String?> getPaymentSessionId() async {
    await checkInit();
    return _prefs!.getString('paymentSessionId');
  }

  Future<bool> logout(BuildContext context ) async {
    try {
      await clearCache();
      bool result = await _prefs?.setBool(isLogin, false) ?? false;
      print('Logout Done');
      context.goNamed(AppPages.login);
      return result;
    } catch (e) {
      print('Logout Error: $e');
      return false;
    }
  }

  Future<void> saveIsChangePassw(String value) async {
    await checkInit();
    await _prefs!.setString('isChangePassw', value);
  }

  saveUserPass(String pass) async {
    await checkInit();
    await _prefs?.setString(userPass, pass);
  }

  Future<String?> getUserPass() async {
    await checkInit();
    return await _prefs?.getString(userPass);
  }

  saveUserFormNo(String formNo) async {
    await checkInit();
    await _prefs?.setString(userFormNo, formNo);
  }

  Future<String> getUserFormNo() async {
    await checkInit();
    var token = _prefs?.getString(userFormNo);
    return token ?? '';
  }

  Future<void> saveFCMToken(String token) async {
    await checkInit();
    await _prefs?.setString(kFCMToken, token);
  }

  Future<String> getFCMToken() async {
    await checkInit();
    var token = _prefs?.getString(kFCMToken) ?? '';
    return token;
  }

  Future<void> saveUserIdNo(String idNo) async {
    await checkInit();
    await _prefs?.setString(userIdNoKey, idNo);
  }

  Future<String> getUserIdNo() async {
    await checkInit();
    return _prefs?.getString(userIdNoKey) ?? '';
  }

  // ------------ NEW: setters/getters for server response ------------
  Future<void> setLId(String lid) async {
    await checkInit();
    await _prefs!.setString(kLId, lid);
  }

  Future<String?> getLId() async {
    await checkInit();
    return _prefs!.getString(kLId);
  }

  Future<void> setHospitalCode(String code) async {
    await checkInit();
    await _prefs!.setString(kHospitalCode, code);
  }

  Future<String?> getHospitalCode() async {
    await checkInit();
    return _prefs!.getString(kHospitalCode);
  }

  Future<void> setHospitalId(String id) async {
    await checkInit();
    await _prefs!.setString(kHospitalId, id);
  }

  Future<String?> getHospitalId() async {
    await checkInit();
    return _prefs!.getString(kHospitalId);
  }

  Future<void> setHUserId(String id) async {
    await checkInit();
    await _prefs!.setString(kHUserId, id);
  }

  Future<String?> getHUserId() async {
    await checkInit();
    return _prefs!.getString(kHUserId);
  }


}
