import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 로컬 세션/온보딩 영속 상태.
///
/// 실제 백엔드 없이(오프라인 mock) 로그인 여부와 온보딩 완료 여부를
/// `shared_preferences`에 저장해, 앱을 다시 켜도 초기 설정 화면이
/// 반복되지 않도록 한다. GoRouter의 redirect/refreshListenable로 쓰인다.
class AppSession extends ChangeNotifier {
  AppSession._();
  static final AppSession instance = AppSession._();

  static const _kLoggedIn = 'auth.loggedIn';
  static const _kOnboarded = 'auth.onboarded';
  static const _kHandle = 'auth.handle';
  static const _kTutorialDone = 'tutorial.done';

  SharedPreferences? _prefs;
  bool loggedIn = false;
  bool onboarded = false;
  bool tutorialDone = false;
  String? handle;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _prefs = prefs;
    loggedIn = prefs.getBool(_kLoggedIn) ?? false;
    onboarded = prefs.getBool(_kOnboarded) ?? false;
    tutorialDone = prefs.getBool(_kTutorialDone) ?? false;
    handle = prefs.getString(_kHandle);
  }

  Future<void> signIn(String handle) async {
    loggedIn = true;
    this.handle = handle;
    await _prefs?.setBool(_kLoggedIn, true);
    await _prefs?.setString(_kHandle, handle);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    onboarded = true;
    await _prefs?.setBool(_kOnboarded, true);
    notifyListeners();
  }

  Future<void> completeTutorial() async {
    tutorialDone = true;
    await _prefs?.setBool(_kTutorialDone, true);
    notifyListeners();
  }

  Future<void> signOut() async {
    loggedIn = false;
    onboarded = false;
    tutorialDone = false;
    handle = null;
    await _prefs?.clear();
    notifyListeners();
  }
}
