import 'package:get/get.dart';
import 'package:uber_shop_app/app/modules/home/views/screens/auth/register_screen.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart'; // gunakan ini untuk HomeView
import '../modules/home/views/screens/auth/login_screen.dart'; // jika juga butuh login
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterScreen(),
      binding: HomeBinding(),
       ),
  ];
}
