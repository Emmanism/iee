part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const LOGIN = _Paths.LOGIN;
  static const SIGNUP = _Paths.SIGNUP;
  static const WRAPPER = _Paths.WRAPPER;
  static const ORDERS = _Paths.ORDERS;
}

abstract class _Paths {
  _Paths._();

  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const WRAPPER = '/wrapper';
  static const ORDERS = '/orders';
}
