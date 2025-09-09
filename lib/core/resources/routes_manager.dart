import 'package:animooo/view/login/screen/login_page.dart';
import 'package:animooo/view/signup/screen/sign_up_page.dart';
import 'package:flutter/material.dart';

class RoutesManager {
  static Route? onGenerateRoute(RouteSettings settings) {
    Widget widget;
    switch (settings.name) {
      case RoutesName.loginPage:
        widget = const LoginPage();
      case RoutesName.signupPage:
        widget = const SignupPage();
      default:
        widget = const Scaffold();
    }
    return MaterialPageRoute(
      builder: (context) => widget,
      settings: settings,
    );
  }
}

class RoutesName {
  static const String loginPage = '/';
  static const String signupPage = '/signup';
}
