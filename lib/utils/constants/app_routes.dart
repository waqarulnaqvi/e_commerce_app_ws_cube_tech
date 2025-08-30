import 'package:e_commerce_app/data/remote/models/product_model.dart';
import 'package:e_commerce_app/data/remote/repository/cart_repo.dart';
import 'package:e_commerce_app/ui/product_detail/bloc/product_bloc.dart';
import 'package:e_commerce_app/ui/product_detail/detailed_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/remote/helper/api_helper.dart';
import '../../data/remote/repository/product_repo.dart';
import '../../data/remote/repository/user_repo.dart';
import '../../ui/authentication/bloc/user_bloc.dart';
import '../../ui/authentication/signup_screen.dart';
import '../../ui/dashboard/screens/dashboard_screen.dart';
import '../../ui/authentication/login_screen.dart';
import '../../ui/my_cart/bloc/cart_bloc.dart';
import '../../ui/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String dashboard = '/dashboard';
  static const String productDetail = '/productDetail';

  static Map<String, WidgetBuilder> mRoutes = {
    splash: (_) => const SplashScreen(),
    login: (_) => BlocProvider(
          create: (context) =>
              UserBloc(userRepo: UserRepository(apiHelper: ApiHelper())),
          child: const LoginScreen(),
        ),
    signUp: (_) => BlocProvider(
          create: (context) =>
              UserBloc(userRepo: UserRepository(apiHelper: ApiHelper())),
          child: const SignUpScreen(),
        ),
    dashboard: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => ProductBloc(
                  productRepo: ProductRepository(apiHelper: ApiHelper())),
            ),
            BlocProvider(
              create: (context) => CartBloc(
                  cartRepository: CartRepository(apiHelper: ApiHelper())),
            ),
          ],
          child: const DashboardScreen(),
        ),
    productDetail: (context) {
      final productModel =
          ModalRoute.of(context)?.settings.arguments as ProductModel;
      return MultiBlocProvider(providers: [
        BlocProvider(
          create: (context) =>
              CartBloc(cartRepository: CartRepository(apiHelper: ApiHelper())),
        ),
      ], child: DetailedScreen(product: productModel));
    },
  };
}
