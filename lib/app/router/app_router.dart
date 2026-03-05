import 'package:go_router/go_router.dart';
import 'package:scholar_shopping_app_opt/features/auth/presentation/views/login_view.dart';
import 'package:scholar_shopping_app_opt/features/auth/presentation/views/register_view.dart';
import 'package:scholar_shopping_app_opt/features/splash/presentation/views/splash_view.dart';
import 'package:scholar_shopping_app_opt/presentation/views/home_view.dart';

abstract class AppRouter {
     
  static final kLoginView = "/LoginView";
  static final kHomeView = "/HomeView";
  static final kRegisterView = "/RegisterView";

 
  static final router = GoRouter(routes: [

    GoRoute(path: '/',builder: (context, state) => const SplashView(),),
    GoRoute(path: kLoginView,builder: (context, state) => const LoginView(),),
    GoRoute(path: kHomeView,builder: (context, state) => const HomeView(),),
    GoRoute(path: kRegisterView,builder: (context, state) => const RegisterView(),),

  ]);
}
