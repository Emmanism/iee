import 'package:get/get.dart';

import '../modules/createaccount/bindings/createaccount_binding.dart';
import '../modules/createaccount/views/createaccount_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/orders/bindings/orders_binding.dart';
import '../modules/orders/views/orders_view.dart';
import '../modules/wrapper/bindings/wrapper_binding.dart';
import '../modules/wrapper/views/wrapper_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const String initial = Routes.LOGIN;

  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage<void>(
      name: _Paths.SIGNUP,
      page: () => const CreateaccountView(),
      binding: CreateaccountBinding(),
    ),
    GetPage<void>(
      name: _Paths.WRAPPER,
      page: () => const WrapperView(),
      binding: WrapperBinding(),
    ),
    GetPage(
      name: _Paths.ORDERS,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
  ];
}
